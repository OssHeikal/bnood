import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/network/api/auth_api_exception.dart';
import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/data/vouchers_error_handler.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_error_handler.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import '../../../../core/domain/money/remote_money_format.dart';
import '../../../../core/shared/pagination/paging_refresh.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import 'package:bnood/features/providers/presentation/providers/provider_detail_provider.dart';
import 'package:bnood/features/clients/presentation/providers/client_craftsmen_list_provider.dart';
import 'package:bnood/features/providers/presentation/providers/client_suppliers_list_provider.dart';
import 'package:bnood/features/projects/presentation/providers/project_detail_provider.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_remote_receipts.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_remote_save_result.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_sheet_receipt.dart';
import '../../../../core/app_state/client_mutation_refresh.dart';

String voucherDatePayload(DateTime date) =>
    DateFormat('y-MM-dd').format(date.toLocal());

Future<RemoteVoucherSaveResult> saveRemoteVoucher({
  required BuildContext context,
  required WidgetRef ref,
  required VoucherDraft draft,
  required int amountMinor,
  required String description,
  required List<VoucherSheetReceipt> receipts,
  List<String> pendingReceiptDeletes = const [],
}) async {
  final repo = ref.read(vouchersRepositoryProvider);
  final voucherDate = voucherDatePayload(draft.date ?? DateTime.now());
  final clientId = draft.clientId!;
  try {
    final AppVoucher voucher;
    final spendShape = draft.usesSpendFields;
    final providerId = spendShape
        ? (draft.expenseType == 'labor'
              ? draft.craftsmanId
              : draft.supplierId)
        : null;
    if (draft.editingTransactionId != null) {
      voucher = await repo.patchVoucher(
        id: draft.editingTransactionId!,
        amountMinor: amountMinor,
        voucherDate: voucherDate,
        method: draft.method,
        description: description.isEmpty ? null : description,
        clearDescription: description.isEmpty,
        itemId: spendShape ? draft.itemId : null,
        providerId: providerId,
        expenseClassification: spendShape ? draft.expenseType : null,
        clearProvider:
            spendShape &&
            draft.expenseType == 'materials' &&
            draft.supplierId == null,
        originalVoucherId: draft.originalVoucherId,
        clearOriginalVoucher:
            draft.isReturnKind && draft.originalVoucherId == null,
      );
    } else {
      voucher = await repo.createVoucher(
        clientId: clientId,
        type: draft.kind,
        amountMinor: amountMinor,
        voucherDate: voucherDate,
        method: draft.method,
        description: description.isEmpty ? null : description,
        itemId: spendShape ? draft.itemId : null,
        providerId: providerId,
        expenseClassification: spendShape ? draft.expenseType : null,
        originalVoucherId: draft.originalVoucherId,
      );
    }

    refreshAfterRemoteVoucherMutation(ref, draft: draft);

    final sync = await syncVoucherReceiptsOnSave(
      repo: repo,
      voucherId: voucher.id,
      receiptIdsToDelete: pendingReceiptDeletes,
      receipts: receipts,
    );

    return RemoteVoucherSaveResult(
      voucherSaved: true,
      voucher: voucher,
      receipts: sync.receipts,
      failedReceiptUploads: sync.failedUploadCount,
      failedReceiptDeletes: sync.failedDeleteCount,
      failedDeleteReceiptIds: sync.failedDeleteIds,
      deletedReceiptIds: sync.deletedReceiptIds,
      lastReceiptError: sync.lastReceiptError,
    );
  } on AuthApiException catch (e) {
    if (!context.mounted) {
      return const RemoteVoucherSaveResult(voucherSaved: false);
    }
    if (await handleVouchersApiAuthError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return const RemoteVoucherSaveResult(voucherSaved: false);
    }
    if (!context.mounted) {
      return const RemoteVoucherSaveResult(voucherSaved: false);
    }
    if (await handleSubscriptionApiError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return const RemoteVoucherSaveResult(voucherSaved: false);
    }
    if (!context.mounted) {
      return const RemoteVoucherSaveResult(voucherSaved: false);
    }
    final l10n = AppLocalizations.of(context);
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return const RemoteVoucherSaveResult(voucherSaved: false);
  }
}

Future<bool> deleteRemoteVoucher({
  required BuildContext context,
  required WidgetRef ref,
  required VoucherDraft draft,
}) async {
  final id = draft.editingTransactionId;
  if (id == null) return false;
  try {
    await ref.read(vouchersRepositoryProvider).deleteVoucher(id);
    refreshAfterRemoteVoucherMutation(ref, draft: draft);
    return true;
  } on AuthApiException catch (e) {
    if (!context.mounted) return false;
    if (await handleVouchersApiAuthError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return false;
    }
    if (context.mounted) {
      final l10n = AppLocalizations.of(context);
      AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    }
    return false;
  }
}

/// Payee provider to refresh after voucher create/update/delete (spend + spend_return).
@visibleForTesting
String? providerIdForVoucherMutationRefresh(VoucherDraft draft) {
  if (!draft.usesSpendFields) return null;
  return draft.expenseType == 'labor'
      ? draft.craftsmanId
      : draft.supplierId;
}

void refreshAfterRemoteVoucherMutation(
  WidgetRef ref, {
  required VoucherDraft draft,
}) {
  final clientId = draft.clientId;
  refreshAfterClientMutation(ref, clientId: clientId);

  if (clientId != null) {
    bumpPagingListRefresh(ref, PagingListIds.clientMovements(clientId));
    ref.invalidate(clientCraftsmenListProvider(clientId));
    ref.invalidate(clientSuppliersListProvider(clientId));
    final projectId = draft.projectId;
    if (projectId != null && projectId.isNotEmpty) {
      refreshProjectDetail(
        ref,
        (clientId: clientId, projectId: projectId),
      );
    }
  }

  final providerId = providerIdForVoucherMutationRefresh(draft);
  if (providerId != null) {
    ref.read(providerDetailProvider(providerId).notifier).refreshSilently();
  }
}

int? parseVoucherAmountInput(String text, {required bool remote}) {
  return remote ? RemoteMoneyFormat.parseMajorInput(text) : null;
}
