import 'package:dio/dio.dart';

import '../network/api/api_response_parser.dart';
import '../network/api/app_dio.dart';
import '../network/api/auth_api_exception.dart';
import '../network/api/auth_interceptor.dart';
import '../data/storage/session_store.dart';
import 'app_media_upload_session.dart';

class AppMediaApi {
  AppMediaApi({Dio? dio, SessionStore? sessionStore})
    : _dio = dio ?? createAppDio(sessionStore ?? SessionStore()),
      _ownsDio = dio == null;

  final Dio _dio;
  final bool _ownsDio;

  Map<String, dynamic> get _authenticatedExtra => {
    AuthInterceptor.authenticatedExtraKey: true,
  };

  void close({bool force = false}) {
    if (_ownsDio) {
      _dio.close(force: force);
    }
  }

  Future<AppMediaUploadSession> beginProjectPhotoUpload({
    required String projectId,
    required String itemId,
    required String mime,
    required int byteSize,
    required int thumbByteSize,
    String? stage,
    String? caption,
    DateTime? capturedAt,
  }) {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/media/uploads',
        data: {
          'purpose': 'project_photo',
          'mime': mime,
          'byte_size': byteSize,
          'thumb_byte_size': thumbByteSize,
          'project_id': projectId,
          'item_id': itemId,
          if (stage != null) 'stage': stage,
          if (caption != null) 'caption': caption,
          if (capturedAt != null) 'captured_at': capturedAt.toUtc().toIso8601String(),
        },
        options: Options(extra: _authenticatedExtra),
      );
      final data = ApiResponseParser.expectData(
        response,
        (json) => json ?? const <String, dynamic>{},
      );
      return AppMediaUploadSession.fromJson(data);
    });
  }

  Future<AppMediaUploadSession> beginVoucherReceiptUpload({
    required String voucherId,
    required String mime,
    required int byteSize,
  }) {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/media/uploads',
        data: {
          'purpose': 'voucher_receipt',
          'mime': mime,
          'byte_size': byteSize,
          'voucher_id': voucherId,
        },
        options: Options(extra: _authenticatedExtra),
      );
      final data = ApiResponseParser.expectData(
        response,
        (json) => json ?? const <String, dynamic>{},
      );
      return AppMediaUploadSession.fromJson(data);
    });
  }

  Future<T> confirmUpload<T>({
    required String assetId,
    required T Function(Map<String, dynamic>? json) parse,
  }) {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/media/uploads/$assetId/confirm',
        options: Options(extra: _authenticatedExtra),
      );
      return ApiResponseParser.expectData(response, parse);
    });
  }

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AuthApiException {
      rethrow;
    } on DioException catch (e) {
      if (e.error is AuthApiException) {
        throw e.error as AuthApiException;
      }
      throw ApiResponseParser.fromDio(e);
    } catch (e, stackTrace) {
      throw ApiResponseParser.fromUnexpected(e, stackTrace);
    }
  }
}