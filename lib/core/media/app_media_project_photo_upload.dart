import 'app_media_api.dart';
import 'app_media_compress.dart';
import 'app_media_upload_session.dart';
import 'app_media_uploader.dart';

class AppMediaProjectPhotoUploadResult {
  const AppMediaProjectPhotoUploadResult({required this.assetId});

  final String assetId;
}

typedef AppMediaProjectPhotoProgress = void Function(
  int fileIndex,
  int fileCount,
  double fraction,
);

/// Presign → PUT display + thumb → confirm for one library photo.
class AppMediaProjectPhotoUpload {
  AppMediaProjectPhotoUpload({
    AppMediaApi? api,
    AppMediaUploader? uploader,
  })  : _api = api ?? AppMediaApi(),
        _uploader = uploader ?? AppMediaUploader();

  final AppMediaApi _api;
  final AppMediaUploader _uploader;

  Future<AppMediaProjectPhotoUploadResult> uploadFile({
    required String projectId,
    required String itemId,
    required String sourcePath,
    String? stage,
    AppMediaProjectPhotoProgress? onProgress,
  }) async {
  AppMediaPreparedUpload? display;
  AppMediaPreparedUpload? thumb;
  try {
    display = await prepareMediaForUpload(
      sourcePath,
      profile: AppMediaCompressProfile.library,
    );
    thumb = await prepareMediaForUpload(
      sourcePath,
      profile: AppMediaCompressProfile.thumb,
    );

    final session = await _api.beginProjectPhotoUpload(
      projectId: projectId,
      itemId: itemId,
      mime: display.mime,
      byteSize: display.byteSize,
      thumbByteSize: thumb.byteSize,
      stage: stage,
      capturedAt: DateTime.now(),
    );

    await _uploader.uploadPreparedFile(
      session: session,
      filePath: display.path,
      onProgress: (sent, total) {
        onProgress?.call(0, 1, total == 0 ? 0 : sent / total * 0.7);
      },
    );

    final thumbSession = AppMediaUploadSession(
      assetId: session.assetId,
      uploadUrl: session.thumbUploadUrl!,
      uploadMethod: session.thumbUploadMethod ?? 'POST',
      uploadHeaders: session.thumbUploadHeaders ?? session.uploadHeaders,
      expiresAt: session.expiresAt,
    );

    await _uploader.uploadPreparedFile(
      session: thumbSession,
      filePath: thumb.path,
      onProgress: (sent, total) {
        onProgress?.call(0, 1, 0.7 + (total == 0 ? 0 : sent / total * 0.25));
      },
    );

    final result = await _api.confirmUpload<AppMediaProjectPhotoUploadResult>(
      assetId: session.assetId,
      parse: (json) =>
          AppMediaProjectPhotoUploadResult(assetId: json?['id'] as String? ?? session.assetId),
    );

    onProgress?.call(0, 1, 1);
    return result;
  } finally {
    await display?.dispose();
    await thumb?.dispose();
  }
  }

  void close() => _api.close();
}