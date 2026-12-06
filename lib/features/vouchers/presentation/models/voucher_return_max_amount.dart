import 'package:bnood/features/clients/data/clients_providers.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/domain/voucher_return_amount.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef VoucherProviderRead = T Function<T>(ProviderListenable<T> provider);

/// Return max for the amount field / summary card (minor units).
Future<int?> resolveReturnMaxAmountMinor(
  VoucherProviderRead read,
  VoucherDraft draft,
) async {
  if (draft.kind == AppVoucherTypes.spendReturn) {
    if (draft.clientId == null ||
        draft.originalVoucherId == null ||
        draft.originalVoucherAmountMinor == null) {
      return null;
    }
    return read(vouchersRepositoryProvider).maxReturnableAmountMinor(
      clientId: draft.clientId!,
      originalVoucherId: draft.originalVoucherId!,
      originalAmountMinor: draft.originalVoucherAmountMinor!,
      excludeVoucherId: draft.editingTransactionId,
    );
  }

  if (draft.kind == AppVoucherTypes.clientRefund) {
    if (draft.clientId == null) return null;
    final record = await read(clientsRepositoryProvider).getClient(draft.clientId!);
    final remaining = record.balances?.remainingPiastres ?? 0;
    final editAdd = draft.editingTransactionId != null
        ? (draft.amountPiastres ?? 0)
        : 0;

    int? originalCap;
    if (draft.originalVoucherId != null &&
        draft.originalVoucherAmountMinor != null) {
      originalCap = await read(vouchersRepositoryProvider).maxReturnableAmountMinor(
        clientId: draft.clientId!,
        originalVoucherId: draft.originalVoucherId!,
        originalAmountMinor: draft.originalVoucherAmountMinor!,
        excludeVoucherId: draft.editingTransactionId,
      );
    }

    return clientRefundCapMinor(
      clientRemainingMinor: remaining,
      originalReturnableMinor: originalCap,
      editSelfAmountMinor: editAdd,
    );
  }

  return null;
}