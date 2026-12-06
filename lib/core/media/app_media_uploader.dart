import 'dart:io';

import 'package:dio/dio.dart';

import 'app_media_upload_session.dart';
import 'app_media_upload_url.dart';

typedef AppMediaUploadProgress = void Function(int sent, int total);

class AppMediaUploadException implements Exception {
  AppMediaUploadException(this.message, {this.retryable = true});

  final String message;
  final bool retryable;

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

    try {
      await _dio.request<void>(
        resolved,
        data: bytes,
        options: Options(
          method: verb,
          headers: headers,
          contentType: headers['Content-Type'],
          validateStatus: (code) => code != null && code >= 200 && code < 300,
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 1),
        ),
        onSendProgress: onProgress == null
            ? null
            : (sent, total) => onProgress(sent, total),
      );
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final retryable = status == null ||
          status == 408 ||
          status == 429 ||
          status >= 500;
      throw AppMediaUploadException(
        'Media upload failed (${status ?? 'network'})',
        retryable: retryable,
      );
    }
  }
}