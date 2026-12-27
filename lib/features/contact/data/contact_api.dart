import 'package:dio/dio.dart';

import 'package:bnood/core/data/storage/session_store.dart';
import 'package:bnood/core/network/api/api_response_parser.dart';
import 'package:bnood/core/network/api/app_dio.dart';
import 'package:bnood/core/network/api/auth_api_exception.dart';
import 'contact_info.dart';

class ContactApi {
  ContactApi({Dio? dio, SessionStore? sessionStore})
    : _dio = dio ?? createAppDio(sessionStore ?? SessionStore()),
      _ownsDio = dio == null;

  final Dio _dio;
  final bool _ownsDio;

  void close({bool force = false}) {
    if (_ownsDio) {
      _dio.close(force: force);
    }
  }

  Future<ContactInfo> fetchInfo() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/v1/contact-info');
      return ApiResponseParser.expectData(
        response,
        ContactInfo.fromDataJson,
      );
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

  Future<void> submitContact({
    required String name,
    required String mobile,
    required String message,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/contact',
        data: {
          'name': name,
          'mobile': mobile,
          'message': message,
        },
      );
      ApiResponseParser.expectData<void>(response, (_) {});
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