import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'app_media_upload_headers.dart';
import 'app_media_upload_session.dart';
import 'app_media_upload_url.dart';

typedef AppMediaUploadProgress = void Function(int sent, int total);

class AppMediaUploadException implements Exception {
  AppMediaUploadException(this.message, {this.retryable = true, this.cause});

  final String message;
  final bool retryable;
  final Object? cause;

  @override
  String toString() => message;
}

/// Byte uploads to presigned URLs (R2 PUT or signed Laravel POST).
class AppMediaUploader {
  AppMediaUploader({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  Future<void> uploadPreparedFile({
    required AppMediaUploadSession session,
    required String filePath,
    AppMediaUploadProgress? onProgress,
  }) async {
    final bytes = await File(filePath).readAsBytes();
    await uploadBytes(
      uploadUrl: session.uploadUrl,
      method: session.uploadMethod,
      headers: session.uploadHeaders,
      bytes: bytes,
      onProgress: onProgress,
    );
  }

  Future<void> uploadBytes({
    required String uploadUrl,
    required String method,
    required Map<String, String> headers,
    required List<int> bytes,
    AppMediaUploadProgress? onProgress,
  }) async {
    final resolved = resolveMediaUploadUrl(uploadUrl);
    final verb = method.toUpperCase();
    final body = Uint8List.fromList(bytes);
    final normalized = parseMediaUploadHeaders(headers);

    if (verb == 'PUT') {
      await _putWithHttpClient(
        Uri.parse(resolved),
        body,
        normalized,
        onProgress,
      );
      return;
    }

    final contentType =
        normalized.remove('Content-Type') ?? normalized.remove('content-type');
    final postHeaders = Map<String, String>.from(normalized);
    postHeaders.putIfAbsent('Content-Length', () => '${body.length}');

    try {
      await _dio.request<void>(
        resolved,
        data: body,
        options: Options(
          method: verb,
          headers: postHeaders,
          contentType: contentType ?? 'application/octet-stream',
          validateStatus: (code) => code != null && code >= 200 && code < 300,
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 1),
        ),
        onSendProgress: onProgress == null
            ? null
            : (sent, total) => onProgress(sent, total),
      );
    } on DioException catch (e) {
      throw _dioFailure(e);
    }
  }

  Future<void> _putWithHttpClient(
    Uri uri,
    Uint8List bytes,
    Map<String, String> headers,
    AppMediaUploadProgress? onProgress,
  ) async {
    final client = HttpClient();
    try {
      final request = await client.openUrl('PUT', uri);
      request.contentLength = bytes.length;
      request.persistentConnection = false;

      headers.forEach((name, value) {
        request.headers.set(name, value);
      });

      var sent = 0;
      const chunk = 64 * 1024;
      for (var offset = 0; offset < bytes.length; offset += chunk) {
        final end = offset + chunk > bytes.length ? bytes.length : offset + chunk;
        request.add(bytes.sublist(offset, end));
        sent = end;
        onProgress?.call(sent, bytes.length);
      }

      final response = await request.close();
      final status = response.statusCode;
      if (status < 200 || status >= 300) {
        throw AppMediaUploadException(
          'Media upload failed ($status)',
          retryable: status == 408 || status == 429 || status >= 500,
        );
      }
      await response.drain();
      onProgress?.call(bytes.length, bytes.length);
    } on AppMediaUploadException {
      rethrow;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('AppMediaUploader PUT failed: $e\n$st');
      }
      throw AppMediaUploadException(
        'Media upload failed (network)',
        cause: e,
      );
    } finally {
      client.close(force: true);
    }
  }

  AppMediaUploadException _dioFailure(DioException e) {
    final status = e.response?.statusCode;
    if (kDebugMode) {
      debugPrint('AppMediaUploader Dio failed: $e');
    }
    final retryable = status == null ||
        status == 408 ||
        status == 429 ||
        status >= 500;
    return AppMediaUploadException(
      'Media upload failed (${status ?? 'network'})',
      retryable: retryable,
      cause: e,
    );
  }
}