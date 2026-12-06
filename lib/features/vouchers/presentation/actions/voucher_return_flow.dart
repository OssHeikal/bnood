import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/core/domain/money/remote_money_format.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_return_max_amount.dart';
import 'package:bnood/features/providers/data/app_provider_record.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

String voucherOriginalLinkLabel(AppVoucher voucher, {String? localeCode}) {
  final date = DateFormat.yMMMd(
    localeCode == 'ar' ? 'ar_EG' : 'en_US',
  ).format(voucher.voucherDate.toLocal());
  final amount = RemoteMoneyFormat.formatMinor(
    voucher.amountMinor,
    locale: localeCode == 'ar' ? 'ar' : 'en',
  );
  return '$date · $amount';
}

Future<VoucherDraft> linkedReturnDraftFromOriginal({
  required AppVoucher original,
  required String returnKind,
  required String projectId,
  required T Function<T>(ProviderListenable<T> provider) read,
}) async {
  final label = voucherOriginalLinkLabel(original);
  final base = VoucherDraft(
    clientId: original.clientId,
    projectId: projectId,
    clientLabel: original.clientName,
    kind: returnKind,
    expenseType: original.expenseClassification ?? 'materials',
    method: original.method,
    itemId: original.itemId,
    itemLabel: original.itemName,
    supplierId: original.supplierId,
    supplierLabel: original.expenseClassification == 'materials'
        ? original.providerName
        : null,
    craftsmanId: original.craftsmanId,
    craftsmanLabel: original.expenseClassification == 'labor'
        ? original.providerName
        : null,
    date: original.voucherDate.isAfter(DateTime.now())
        ? DateTime.now()
        : original.voucherDate,
    originalVoucherId: original.id,
    originalVoucherLabel: label,
    originalVoucherDate: original.voucherDate,
    originalVoucherAmountMinor: original.amountMinor,
    providerLinkedToClient:
        original.usesSpendShape && original.providerId != null ? true : null,
  );
  final maxMinor = await resolveReturnMaxAmountMinor(read, base);
  return base.copyWith(maxReturnAmountMinor: maxMinor);
}

VoucherDraft providerPrefilledSpendReturnDraft({
  required AppProvider provider,
  DateTime? date,
}) {
  final isLabor = provider.type == AppProviderType.craftsman;
  return VoucherDraft(
    kind: AppVoucherTypes.spendReturn,
    expenseType: isLabor ? 'labor' : 'materials',
    date: date ?? DateTime.now(),
    craftsmanId: isLabor ? provider.id : null,
    craftsmanLabel: isLabor ? provider.name : null,
    supplierId: isLabor ? null : provider.id,
    supplierLabel: isLabor ? null : provider.name,
  );
}