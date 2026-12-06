import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

/// Online receipt upload cap (API validation).
const mediaReceiptApiMaxBytes = 5 * 1024 * 1024;

/// Stay slightly under [mediaReceiptApiMaxBytes] on the wire.
const mediaReceiptUploadTargetBytes = 4900000;

const mediaReceiptMaxLongEdge = 1920;

const mediaLibraryMaxLongEdge = 1600;
const mediaLibraryTargetBytes = 300000;

const mediaLogoMaxLongEdge = 512;
const mediaLogoTargetBytes = 200000;

const mediaThumbMaxLongEdge = 480;
const mediaThumbTargetBytes = 40000;

enum AppMediaCompressProfile { receipt, library, logo, thumb }

class AppMediaCompressionException implements Exception {
  const AppMediaCompressionException();
}

enum _MediaOutputFormat { jpeg, png, webp }

class AppMediaPreparedUpload {
  const AppMediaPreparedUpload({
    required this.path,
    required this.deleteAfterUpload,
    required this.mime,
    required this.byteSize,
  });

  final String path;
  final bool deleteAfterUpload;
  final String mime;
  final int byteSize;

  Future<void> dispose() async {
    if (!deleteAfterUpload) return;
    try {
      await File(path).delete();
    } catch (_) {}
  }
}

String mediaMimeForPath(String path) {
  switch (p.extension(path).toLowerCase()) {
    case '.png':
      return 'image/png';
    case '.webp':
      return 'image/webp';
    default:
      return 'image/jpeg';
  }
}

Future<AppMediaPreparedUpload> prepareMediaForUpload(
  String sourcePath, {
  required AppMediaCompressProfile profile,
}) async {
  return switch (profile) {
    AppMediaCompressProfile.receipt => _prepareReceipt(sourcePath),
    AppMediaCompressProfile.library => _prepareLibrary(sourcePath),
    AppMediaCompressProfile.logo => _prepareLogo(sourcePath),
    AppMediaCompressProfile.thumb => _prepareThumb(sourcePath),
  };
}

Future<AppMediaPreparedUpload> _prepareReceipt(String sourcePath) async {
  final source = File(sourcePath);
  if (!await source.exists()) {
    throw const AppMediaCompressionException();
  }
  final raw = await source.readAsBytes();
  final decoded = img.decodeImage(raw);
  if (decoded == null) {
    throw const AppMediaCompressionException();
  }
  final oriented = img.bakeOrientation(decoded);
  final longEdge = math.max(oriented.width, oriented.height);
  if (raw.length <= mediaReceiptUploadTargetBytes &&
      longEdge <= mediaReceiptMaxLongEdge) {
    return AppMediaPreparedUpload(
      path: sourcePath,
      deleteAfterUpload: false,
      mime: mediaMimeForPath(sourcePath),
      byteSize: raw.length,
    );
  }

  final encoded = _encodeUntilCap(
    oriented,
    _formatForSourcePath(sourcePath),
    maxBytes: mediaReceiptApiMaxBytes,
    startQuality: 88,
    startEdge: mediaReceiptMaxLongEdge,
  );
  final outPath = _tempPath(sourcePath, encoded.format);
  await File(outPath).writeAsBytes(encoded.bytes, flush: true);
  return AppMediaPreparedUpload(
    path: outPath,
    deleteAfterUpload: true,
    mime: encoded.mime,
    byteSize: encoded.bytes.length,
  );
}

Future<AppMediaPreparedUpload> _prepareLibrary(String sourcePath) async {
  final encoded = await _compressProfile(
    sourcePath,
    maxLongEdge: mediaLibraryMaxLongEdge,
    maxBytes: mediaLibraryTargetBytes,
    forceJpeg: true,
  );
  final outPath = _tempPath(sourcePath, _MediaOutputFormat.jpeg);
  await File(outPath).writeAsBytes(encoded.bytes, flush: true);
  return AppMediaPreparedUpload(
    path: outPath,
    deleteAfterUpload: true,
    mime: 'image/jpeg',
    byteSize: encoded.bytes.length,
  );
}

Future<AppMediaPreparedUpload> _prepareLogo(String sourcePath) async {
  final encoded = await _compressProfile(
    sourcePath,
    maxLongEdge: mediaLogoMaxLongEdge,
    maxBytes: mediaLogoTargetBytes,
    forceJpeg: true,
  );
  final outPath = _tempPath(sourcePath, _MediaOutputFormat.jpeg);
  await File(outPath).writeAsBytes(encoded.bytes, flush: true);
  return AppMediaPreparedUpload(
    path: outPath,
    deleteAfterUpload: true,
    mime: 'image/jpeg',
    byteSize: encoded.bytes.length,
  );
}

Future<AppMediaPreparedUpload> _prepareThumb(String sourcePath) async {
  final encoded = await _compressProfile(
    sourcePath,
    maxLongEdge: mediaThumbMaxLongEdge,
    maxBytes: mediaThumbTargetBytes,
    forceJpeg: true,
  );
  final outPath = _tempPath(sourcePath, _MediaOutputFormat.jpeg);
  await File(outPath).writeAsBytes(encoded.bytes, flush: true);
  return AppMediaPreparedUpload(
    path: outPath,
    deleteAfterUpload: true,
    mime: 'image/jpeg',
    byteSize: encoded.bytes.length,
  );
}

class _EncodedMedia {
  const _EncodedMedia({
    required this.bytes,
    required this.format,
    required this.mime,
  });

  final List<int> bytes;
  final _MediaOutputFormat format;
  final String mime;
}

Future<_EncodedMedia> _compressProfile(
  String sourcePath, {
  required int maxLongEdge,
  required int maxBytes,
  required bool forceJpeg,
}) async {
  final raw = await File(sourcePath).readAsBytes();
  final decoded = img.decodeImage(raw);
  if (decoded == null) {
    throw const AppMediaCompressionException();
  }
  final oriented = img.bakeOrientation(decoded);
  final format = forceJpeg
      ? _MediaOutputFormat.jpeg
      : _formatForSourcePath(sourcePath);
  final encoded = _encodeUntilCap(
    oriented,
    format,
    maxBytes: maxBytes,
    startQuality: 85,
    startEdge: maxLongEdge,
  );
  return encoded;
}

_EncodedMedia _encodeUntilCap(
  img.Image oriented,
  _MediaOutputFormat format, {
  required int maxBytes,
  required int startQuality,
  required int startEdge,
}) {
  var quality = startQuality;
  var edge = startEdge;
  List<int>? encoded;

  for (var attempt = 0; attempt < 20; attempt++) {
    final working = _resizeLongEdge(oriented, edge);
    encoded = _encode(working, format, quality);
    if (encoded.length <= maxBytes) {
      break;
    }

    if (format == _MediaOutputFormat.png ||
        format == _MediaOutputFormat.webp) {
      format = _MediaOutputFormat.jpeg;
      quality = 85;
      continue;
    }

    if (quality > 45) {
      quality -= 7;
      continue;
    }

    if (edge > 640) {
      edge = (edge * 0.85).round();
      quality = 82;
      continue;
    }

    throw const AppMediaCompressionException();
  }

  if (encoded == null || encoded.length > maxBytes) {
    throw const AppMediaCompressionException();
  }

  return _EncodedMedia(
    bytes: encoded,
    format: format,
    mime: _mimeForFormat(format),
  );
}

_MediaOutputFormat _formatForSourcePath(String sourcePath) {
  switch (p.extension(sourcePath).toLowerCase()) {
    case '.png':
      return _MediaOutputFormat.png;
    case '.webp':
      return _MediaOutputFormat.webp;
    default:
      return _MediaOutputFormat.jpeg;
  }
}

String _mimeForFormat(_MediaOutputFormat format) {
  return switch (format) {
    _MediaOutputFormat.jpeg => 'image/jpeg',
    _MediaOutputFormat.png => 'image/png',
    _MediaOutputFormat.webp => 'image/webp',
  };
}

String _tempPath(String sourcePath, _MediaOutputFormat format) {
  final ext = switch (format) {
    _MediaOutputFormat.jpeg => '.jpg',
    _MediaOutputFormat.png => '.png',
    _MediaOutputFormat.webp => '.webp',
  };
  return p.join(
    p.dirname(sourcePath),
    'media_upload_${DateTime.now().microsecondsSinceEpoch}$ext',
  );
}

List<int> _encode(img.Image image, _MediaOutputFormat format, int quality) {
  return switch (format) {
    _MediaOutputFormat.jpeg => img.encodeJpg(image, quality: quality),
    _MediaOutputFormat.png => img.encodePng(image, level: 6),
    _MediaOutputFormat.webp => img.encodeJpg(image, quality: quality),
  };
}

img.Image _resizeLongEdge(img.Image image, int maxLongEdge) {
  final w = image.width;
  final h = image.height;
  final long = math.max(w, h);
  if (long <= maxLongEdge) return image;
  if (w >= h) {
    return img.copyResize(
      image,
      width: maxLongEdge,
      interpolation: img.Interpolation.linear,
    );
  }
  return img.copyResize(
    image,
    height: maxLongEdge,
    interpolation: img.Interpolation.linear,
  );
}