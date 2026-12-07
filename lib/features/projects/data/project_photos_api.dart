import 'package:dio/dio.dart';

import '../../../core/network/api/api_response_parser.dart';
import '../../../core/network/api/app_dio.dart';
import '../../../core/network/api/auth_api_exception.dart';
import '../../../core/network/api/auth_interceptor.dart';
import '../../../core/data/storage/session_store.dart';
import 'project_photo_models.dart';

class ProjectPhotosApi {
  ProjectPhotosApi({Dio? dio, SessionStore? sessionStore})
    : _dio = dio ?? createAppDio(sessionStore ?? SessionStore()),
      _ownsDio = dio == null;

  final Dio _dio;
  final bool _ownsDio;

  Map<String, dynamic> get _authExtra => {
    AuthInterceptor.authenticatedExtraKey: true,
  };

  void close({bool force = false}) {
    if (_ownsDio) {
      _dio.close(force: force);
    }
  }

  Future<ProjectPhotosPage> listProjectPhotos({
    required String projectId,
    String? itemId,
    String? stage,
    String? cursor,
  }) {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/projects/$projectId/photos',
        queryParameters: {
          if (itemId != null) 'item_id': itemId,
          if (stage != null) 'stage': stage,
          if (cursor != null) 'cursor': cursor,
        },
        options: Options(extra: _authExtra),
      );

      final data = ApiResponseParser.expectData(
        response,
        (json) => json ?? const <String, dynamic>{},
      );

      return ProjectPhotosPage.fromJson(data);
    });
  }

  Future<void> deletePhoto(String photoId) {
    return _guard(() async {
      await _dio.delete<void>(
        '/v1/photos/$photoId',
        options: Options(extra: _authExtra),
      );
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