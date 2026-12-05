import 'package:bnood/core/network/api/app_dio.dart';
import 'package:bnood/features/projects/data/office_projects_api.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_session_store.dart';
import 'support/scripted_dio_adapter.dart';

void main() {
  test('archiveProject POSTs /v1/projects/{id}/archive', () async {
    RequestOptions? captured;
    final dio = createAppDio(FakeSessionStore(token: 'tok'));
    dio.httpClientAdapter = ScriptedDioAdapter((options) async {
      captured = options;
      return jsonResponse('{"success":true,"message":"ok"}');
    });
    final api = OfficeProjectsApi(dio: dio);

    await api.archiveProject('01JPROJ');
    api.close();

    expect(captured!.uri.path, endsWith('/v1/projects/01JPROJ/archive'));
    expect(captured!.method, 'POST');
  });

  test('deleteProject DELETEs /v1/projects/{id}', () async {
    RequestOptions? captured;
    final dio = createAppDio(FakeSessionStore(token: 'tok'));
    dio.httpClientAdapter = ScriptedDioAdapter((options) async {
      captured = options;
      return jsonResponse('{"success":true,"message":"ok"}');
    });
    final api = OfficeProjectsApi(dio: dio);

    await api.deleteProject('01JPROJ');
    api.close();

    expect(captured!.uri.path, endsWith('/v1/projects/01JPROJ'));
    expect(captured!.method, 'DELETE');
  });
}