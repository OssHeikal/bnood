import 'package:bnood/core/media/app_media_upload_headers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parseMediaUploadHeaders strips Host and flattens arrays', () {
    final parsed = parseMediaUploadHeaders({
      'Host': ['b3c3.r2.cloudflarestorage.com'],
      'Content-Type': ['image/jpeg'],
      'Content-Length': '1200',
    });

    expect(parsed.containsKey('Host'), isFalse);
    expect(parsed['Content-Type'], 'image/jpeg');
    expect(parsed['Content-Length'], '1200');
  });

  test('parseMediaUploadHeaders treats JSON array as empty', () {
    expect(parseMediaUploadHeaders([]), isEmpty);
    expect(parseMediaUploadHeaders(<String>[]), isEmpty);
  });

  test('parseMediaUploadHeaders returns empty when only Host', () {
    expect(
      parseMediaUploadHeaders({
        'Host': ['example.r2.cloudflarestorage.com'],
      }),
      isEmpty,
    );
  });
}