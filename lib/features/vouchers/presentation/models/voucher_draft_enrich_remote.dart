import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bnood/features/clients/data/clients_providers.dart';
import 'package:bnood/features/items/data/items_providers.dart';
import 'package:bnood/features/providers/data/providers_riverpod.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';

Future<VoucherDraft> enrichVoucherDraftRemote(
  ProviderContainer container,
  VoucherDraft draft,
) async {
  var next = draft;

  if (next.clientLabel == null && next.clientId != null) {
    final client = await container
        .read(clientsRepositoryProvider)
        .getClient(next.clientId!);
    next = next.copyWith(
      clientLabel: client.client.name,
      projectId: client.project.id,
    );
  }

  if (next.editingTransactionId != null) {
    final voucher = await container
        .read(vouchersRepositoryProvider)
        .getVoucher(next.editingTransactionId!);
    final hasLinkedProvider =
        voucher.usesSpendShape &&
        (voucher.supplierId != null || voucher.craftsmanId != null);
    next = next.copyWith(
      clientLabel: voucher.clientName ?? next.clientLabel,
      itemLabel: voucher.itemName ?? next.itemLabel,
      supplierLabel: voucher.expenseClassification == 'materials'
          ? voucher.providerName ?? next.supplierLabel
          : next.supplierLabel,
      craftsmanLabel: voucher.expenseClassification == 'labor'
          ? voucher.providerName ?? next.craftsmanLabel
          : next.craftsmanLabel,
      providerLinkedToClient: hasLinkedProvider
          ? true
          : next.providerLinkedToClient,
      originalVoucherId: voucher.originalVoucherId ?? next.originalVoucherId,
    );
    final originalId = voucher.originalVoucherId;
    if (originalId != null && originalId.isNotEmpty && next.clientId != null) {
      final original = await container
          .read(vouchersRepositoryProvider)
          .getVoucher(originalId);
      final maxMinor = await container
          .read(vouchersRepositoryProvider)
          .maxReturnableAmountMinor(
            clientId: next.clientId!,
            originalVoucherId: original.id,
            originalAmountMinor: original.amountMinor,
            excludeVoucherId: next.editingTransactionId,
          );
      next = next.copyWith(
        originalVoucherAmountMinor: original.amountMinor,
        originalVoucherDate: original.voucherDate,
        maxReturnAmountMinor: maxMinor,
        itemId: original.itemId ?? next.itemId,
        itemLabel: original.itemName ?? next.itemLabel,
        expenseType: original.expenseClassification ?? next.expenseType,
        supplierId: original.supplierId ?? next.supplierId,
        supplierLabel: original.expenseClassification == 'materials'
            ? original.providerName ?? next.supplierLabel
            : next.supplierLabel,
        craftsmanId: original.craftsmanId ?? next.craftsmanId,
        craftsmanLabel: original.expenseClassification == 'labor'
            ? original.providerName ?? next.craftsmanLabel
            : next.craftsmanLabel,
      );
    }
  }

  if (next.itemLabel == null && next.itemId != null) {
    try {
      final item = await container
          .read(itemsRepositoryProvider)
          .getItem(next.itemId!);
      next = next.copyWith(itemLabel: item.name);
    } catch (_) {}
  }

  if (next.supplierLabel == null && next.supplierId != null) {
    try {
      final provider = await container
          .read(appProvidersRepositoryProvider)
          .getProvider(next.supplierId!);
      next = next.copyWith(supplierLabel: provider.name);
    } catch (_) {}
  }

  if (next.craftsmanLabel == null && next.craftsmanId != null) {
    try {
      final provider = await container
          .read(appProvidersRepositoryProvider)
          .getProvider(next.craftsmanId!);
      next = next.copyWith(craftsmanLabel: provider.name);
    } catch (_) {}
  }

  return next;
}
