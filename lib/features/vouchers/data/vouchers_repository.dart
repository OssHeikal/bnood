import 'package:bnood/core/media/app_media_voucher_receipt_upload.dart';
import 'package:bnood/features/vouchers/data/vouchers_api.dart';
import 'package:bnood/features/vouchers/data/app_voucher_receipt.dart';
import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/domain/voucher_return_amount.dart'
    as return_cap;

class VouchersRepository {
  VouchersRepository(
    this._api, {
    AppMediaVoucherReceiptUpload? receiptMediaUpload,
  }) : _receiptMediaUpload = receiptMediaUpload ?? AppMediaVoucherReceiptUpload();

  final VouchersApi _api;
  final AppMediaVoucherReceiptUpload _receiptMediaUpload;

  Future<VouchersListPage> listVouchers({
    String? q,
    String? type,
    int page = 1,
    int perPage = 50,
  }) => _api.listVouchers(q: q, type: type, page: page, perPage: perPage);

  Future<VouchersListPage> listClientVouchers({
    required String clientId,
    String? q,
    String? type,
    String? itemId,
    String? from,
    String? to,
    String sort = 'date_desc',
    int page = 1,
    int perPage = 50,
  }) => _api.listClientVouchers(
    clientId: clientId,
    q: q,
    type: type,
    itemId: itemId,
    from: from,
    to: to,
    sort: sort,
    page: page,
    perPage: perPage,
  );

  Future<VouchersListPage> listProviderVouchers({
    required String providerId,
    String? q,
    String? type,
    int page = 1,
    int perPage = 50,
  }) => _api.listProviderVouchers(
    providerId: providerId,
    q: q,
    type: type,
    page: page,
    perPage: perPage,
  );

  Future<List<AppVoucher>> listAllClientVouchers(
    String clientId, {
    String? type,
  }) => _listAll(
    (page) => listClientVouchers(clientId: clientId, type: type, page: page),
  );

  Future<List<AppVoucher>> listAllProviderVouchers(String providerId) =>
      _listAll(
        (page) => listProviderVouchers(providerId: providerId, page: page),
      );

  Future<AppVoucher> getVoucher(String id) => _api.getVoucher(id);

  Future<AppVoucher> createVoucher({
    required String clientId,
    required String type,
    required int amountMinor,
    required String voucherDate,
    required String method,
    String? description,
    String? itemId,
    String? providerId,
    String? expenseClassification,
    String? originalVoucherId,
  }) => _api.createVoucher(
    clientId: clientId,
    type: type,
    amountMinor: amountMinor,
    voucherDate: voucherDate,
    method: method,
    description: description,
    itemId: itemId,
    providerId: providerId,
    expenseClassification: expenseClassification,
    originalVoucherId: originalVoucherId,
  );

  Future<AppVoucher> patchVoucher({
    required String id,
    int? amountMinor,
    String? voucherDate,
    String? method,
    String? description,
    bool clearDescription = false,
    String? itemId,
    String? providerId,
    String? expenseClassification,
    bool clearProvider = false,
    String? originalVoucherId,
    bool clearOriginalVoucher = false,
  }) => _api.patchVoucher(
    id: id,
    amountMinor: amountMinor,
    voucherDate: voucherDate,
    method: method,
    description: description,
    clearDescription: clearDescription,
    itemId: itemId,
    providerId: providerId,
    expenseClassification: expenseClassification,
    clearProvider: clearProvider,
    originalVoucherId: originalVoucherId,
    clearOriginalVoucher: clearOriginalVoucher,
  );

  Future<int> maxReturnableAmountMinor({
    required String clientId,
    required String originalVoucherId,
    required int originalAmountMinor,
    String? excludeVoucherId,
  }) async {
    final returns = await listAllClientVouchers(
      clientId,
      type: 'return',
    );
    final amounts = <int>[];
    for (final voucher in returns) {
      if (voucher.originalVoucherId != originalVoucherId) continue;
      if (excludeVoucherId != null && voucher.id == excludeVoucherId) continue;
      amounts.add(voucher.amountMinor);
    }
    return return_cap.maxReturnableAmountMinor(
      originalAmountMinor: originalAmountMinor,
      linkedReturnAmounts: amounts,
    );
  }

  Future<void> deleteVoucher(String id) => _api.deleteVoucher(id);

  Future<List<AppVoucherReceipt>> listVoucherReceipts(String voucherId) =>
      _api.listVoucherReceipts(voucherId);

  Future<AppVoucherReceipt> uploadVoucherReceipt({
    required String voucherId,
    required String filePath,
    required String filename,
  }) => _receiptMediaUpload.upload(
    voucherId: voucherId,
    filePath: filePath,
  );

  Future<List<int>> downloadReceiptBytes(String receiptId) =>
      _api.downloadReceiptBytes(receiptId);

  Future<void> deleteReceipt(String receiptId) => _api.deleteReceipt(receiptId);

  Future<List<AppVoucher>> _listAll(
    Future<VouchersListPage> Function(int page) fetch,
  ) async {
    final all = <AppVoucher>[];
    var page = 1;
    while (true) {
      final result = await fetch(page);
      all.addAll(result.items);
      if (!result.hasMore) break;
      page++;
    }
    return all;
  }
}
