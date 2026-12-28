import 'package:bnood/core/media/app_media_upload_session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromJson accepts upload_headers as empty JSON array', () {
    final session = AppMediaUploadSession.fromJson({
      'asset_id': '01ARZ3NDEKTSV4RRFFQ69G5FAV',
      'upload_url': 'https://example.test/object',
      'upload_method': 'PUT',
      'upload_headers': [],
      'thumb_upload_url': 'https://example.test/thumb',
      'thumb_upload_method': 'PUT',
      'thumb_upload_headers': [],
      'expires_at': '2026-12-27T18:34:55+00:00',
    });

    expect(session.uploadHeaders, isEmpty);
    expect(session.thumbUploadHeaders, isEmpty);
  });
}