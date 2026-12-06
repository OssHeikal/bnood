import 'package:bnood/core/media/app_media_api.dart';
import 'package:bnood/core/media/app_media_compress.dart';
import 'package:bnood/core/media/app_media_uploader.dart';
import 'package:bnood/features/vouchers/data/app_voucher_receipt.dart';

class AppMediaVoucherReceiptUpload {
  AppMediaVoucherReceiptUpload({
    AppMediaApi? mediaApi,
    AppMediaUploader? uploader,
  }) : _mediaApi = mediaApi ?? AppMediaApi(),
       _uploader = uploader ?? AppMediaUploader();

  final AppMediaApi _mediaApi;
  final AppMediaUploader _uploader;

  Future<AppVoucherReceipt> upload({
    required String voucherId,
    required String filePath,
    AppMediaUploadProgress? onProgress,
  }) async {
    AppMediaPreparedUpload? prepared;
    try {
      prepared = await prepareMediaForUpload(
        filePath,
        profile: AppMediaCompressProfile.receipt,
      );

      final session = await _mediaApi.beginVoucherReceiptUpload(
        voucherId: voucherId,
        mime: prepared.mime,
        byteSize: prepared.byteSize,
      );

      await _uploader.uploadPreparedFile(
        session: session,
        filePath: prepared.path,
        onProgress: onProgress,
      );

      return _mediaApi.confirmUpload(
        assetId: session.assetId,
        parse: (json) => AppVoucherReceipt.fromDataJson(json ?? const {}),
      );
    } finally {
      await prepared?.dispose();
    }
  }
}