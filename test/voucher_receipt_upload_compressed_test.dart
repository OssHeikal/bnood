import 'dart:io';
import 'dart:math' as math;

import 'package:bnood/core/media/app_media_api.dart';
import 'package:bnood/core/media/app_media_uploader.dart';
import 'package:bnood/core/media/app_media_voucher_receipt_upload.dart';
import 'package:bnood/features/vouchers/data/vouchers_api.dart';
import 'package:bnood/features/vouchers/data/vouchers_repository.dart';
import 'package:bnood/features/vouchers/presentation/widgets/receipt_image_compress.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_remote_receipts.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_sheet_receipt.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import 'package:bnood/core/network/api/app_dio.dart';

import 'support/fake_session_store.dart';
import 'support/scripted_dio_adapter.dart';

VouchersApi _vouchersApi(
  Future<ResponseBody> Function(RequestOptions options) handler,
) {
  final dio = createAppDio(FakeSessionStore(token: 'tok'));
  dio.httpClientAdapter = ScriptedDioAdapter(handler);
  return VouchersApi(dio: dio);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('upload posts compressed bytes under 5MB for oversized source', () async {
    final image = img.Image(width: 3600, height: 2700);
    final random = math.Random(3);
    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        image.setPixelRgb(
          x,
          y,
          random.nextInt(256),
          random.nextInt(256),
          random.nextInt(256),
        );
      }
    }
    final noisy = img.encodeJpg(image, quality: 96);
    expect(noisy.length, greaterThan(receiptApiMaxBytes));

    final dir = Directory.systemTemp.createTempSync('bnood_receipt_upload_');
    final source = File('${dir.path}/camera.jpg')..writeAsBytesSync(noisy);

    int? postedLength;
    const assetId = '01ARZ3NDEKTSV4RRFFQ69G5FAV';
    final store = FakeSessionStore(token: 'tok');
    final dio = createAppDio(store);
    dio.httpClientAdapter = ScriptedDioAdapter((options) async {
      final path = options.uri.path;
      if (options.method == 'POST' && path.endsWith('/media/uploads')) {
        final body = options.data as Map<String, dynamic>;
        postedLength = body['byte_size'] as int;
        return jsonResponse(
          '{"success":true,"data":{"asset_id":"$assetId","upload_url":"/api/v1/media/uploads/$assetId/binary?expires=1&signature=sig","upload_method":"POST","upload_headers":{"Content-Type":"image/jpeg","Content-Length":"${body['byte_size']}"},"expires_at":"2026-11-09T10:00:00Z"}}',
        );
      }
      if (options.method == 'POST' &&
          path.contains('/media/uploads/$assetId/binary')) {
        postedLength = (options.data as List<int>).length;
        return jsonResponse('', statusCode: 204);
      }
      if (options.method == 'POST' &&
          path.endsWith('/media/uploads/$assetId/confirm')) {
        return jsonResponse(
          '{"success":true,"data":{"id":"r1","mime":"image/jpeg","size":$postedLength,"created_at":"2026-11-09T10:00:00Z"}}',
        );
      }
      return jsonResponse('{"success":true,"data":{}}');
    });

    final api = VouchersApi(dio: dio);
    final repo = VouchersRepository(
      api,
      receiptMediaUpload: AppMediaVoucherReceiptUpload(
        mediaApi: AppMediaApi(dio: dio),
        uploader: AppMediaUploader(dio: dio),
      ),
    );

    final upload = await uploadPendingReceiptsBestEffort(
      repo: repo,
      voucherId: '01JV',
      receipts: [
        VoucherSheetReceipt(localPath: source.path, needsUpload: true),
      ],
    );

    expect(upload.failedCount, 0);
    expect(postedLength, isNotNull);
    expect(postedLength!, lessThanOrEqualTo(receiptApiMaxBytes));
    expect(upload.receipts.single.serverId, 'r1');
    api.close();
    dir.deleteSync(recursive: true);
  });
}