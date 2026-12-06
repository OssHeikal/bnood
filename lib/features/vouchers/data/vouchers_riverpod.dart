import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bnood/core/media/app_media_api.dart';
import 'package:bnood/core/media/app_media_voucher_receipt_upload.dart';
import 'package:bnood/features/vouchers/data/vouchers_api.dart';
import 'package:bnood/core/data/storage/session_store.dart';
import 'package:bnood/features/vouchers/data/vouchers_repository.dart';

final vouchersApiProvider = Provider<VouchersApi>((ref) {
  final store = ref.watch(sessionStoreProvider);
  final api = VouchersApi(sessionStore: store);
  ref.onDispose(api.close);
  return api;
});

final appMediaApiProvider = Provider<AppMediaApi>((ref) {
  final store = ref.watch(sessionStoreProvider);
  final api = AppMediaApi(sessionStore: store);
  ref.onDispose(api.close);
  return api;
});

final vouchersRepositoryProvider = Provider<VouchersRepository>((ref) {
  return VouchersRepository(
    ref.watch(vouchersApiProvider),
    receiptMediaUpload: AppMediaVoucherReceiptUpload(
      mediaApi: ref.watch(appMediaApiProvider),
    ),
  );
});
