import 'package:bnood/core/media/app_media_compress.dart';

typedef ReceiptImageCompressionException = AppMediaCompressionException;

typedef ReceiptPreparedUpload = AppMediaPreparedUpload;

const receiptApiMaxBytes = mediaReceiptApiMaxBytes;
const receiptUploadTargetBytes = mediaReceiptUploadTargetBytes;
const receiptMaxLongEdge = mediaReceiptMaxLongEdge;

Future<ReceiptPreparedUpload> prepareReceiptImageForUpload(String sourcePath) {
  return prepareMediaForUpload(
    sourcePath,
    profile: AppMediaCompressProfile.receipt,
  );
}