import 'dart:io';

import 'package:bnood/core/media/app_media_uploader.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('PUT upload sends bytes with Content-Length and no Host header', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));

    server.listen((request) async {
      expect(request.method, 'PUT');
      expect(request.headers.value('host'), isNot(contains('must-not-send')));
      expect(request.contentLength, 5);

      final body = await request.fold<List<int>>(
        <int>[],
        (previous, element) => previous..addAll(element),
      );
      expect(body, [1, 2, 3, 4, 5]);

      request.response.statusCode = HttpStatus.noContent;
      await request.response.close();
    });

    final uploader = AppMediaUploader();
    await uploader.uploadBytes(
      uploadUrl: 'http://127.0.0.1:${server.port}/object',
      method: 'PUT',
      headers: const {
        'Host': 'must-not-send.example',
      },
      bytes: [1, 2, 3, 4, 5],
    );
  });
}