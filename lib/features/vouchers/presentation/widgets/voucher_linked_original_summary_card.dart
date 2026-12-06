import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/formatting/display_digits.dart';
import '../../../../core/domain/money/remote_money_format.dart';
import '../../../../core/services/config/extensions/text_style_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_amount.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';

class VoucherLinkedOriginalSummaryCard extends StatelessWidget {
  const VoucherLinkedOriginalSummaryCard({
    super.key,
    required this.returnKind,
    required this.localeCode,
    required this.originalDate,
    required this.originalAmountMinor,
    required this.maxReturnAmountMinor,
    this.itemName,
    this.providerName,
    this.providerTypeLabel,
    this.onChange,
    this.onClear,
  });

  final String returnKind;
  final String localeCode;
  final DateTime originalDate;
  final int originalAmountMinor;
  final int maxReturnAmountMinor;
  final String? itemName;
  final String? providerName;
  final String? providerTypeLabel;
  final VoidCallback? onChange;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dateLabel = DisplayDigits.toWesternDigits(
      DateFormat.yMMMd(localeCode == 'ar' ? 'ar_EG' : 'en_US')
          .format(originalDate.toLocal()),
    );
    final isSpendReturn = returnKind == AppVoucherTypes.spendReturn;

    return AppCard(
      padding: const EdgeInsets.all(AppSize.spaceMD),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSize.spaceSM,
        children: [
          Text(
            l10n.voucherLinkedOriginalSummaryTitle,
            style: context.text.body.semiBold,
          ),
          if (isSpendReturn && itemName != null && itemName!.trim().isNotEmpty)
            _SummaryRow(
              label: l10n.item,
              value: itemName!.trim(),
            ),
          if (isSpendReturn &&
              providerName != null &&
              providerName!.trim().isNotEmpty)
            _SummaryRow(
              label: l10n.voucherReturnProviderLabel,
              value: providerTypeLabel != null &&
                      providerTypeLabel!.trim().isNotEmpty
                  ? '${providerName!.trim()} · ${providerTypeLabel!.trim()}'
                  : providerName!.trim(),
            ),
          _SummaryRow(label: l10n.date, value: dateLabel),
          _SummaryRow(
            label: l10n.voucherOriginalAmountLabel,
            value: RemoteMoneyFormat.formatMinor(
              originalAmountMinor,
              locale: localeCode == 'ar' ? 'ar' : 'en',
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.voucherMaxReturnableLabel,
                  style: context.text.caption.copyWith(
                    color: context.colors.onSurfaceMuted,
                  ),
                ),
              ),
              AppAmount(
                piastres: maxReturnAmountMinor,
                role: AppAmountRole.receive,
                size: AppAmountSize.small,
                localeCode: localeCode,
              ),
            ],
          ),
          if (onChange != null || onClear != null) ...[
            AppSize.spaceXS.gap,
            Row(
              spacing: AppSize.spaceSM,
              children: [
                if (onChange != null)
                  Expanded(
                    child: AppButton.text(
                      text: l10n.voucherChangeOriginalVoucher,
                      onPressed: onChange,
                    ),
                  ),
                if (onClear != null)
                  Expanded(
                    child: AppButton.secondary(
                      text: l10n.voucherClearOriginalVoucher,
                      onPressed: onClear,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: context.text.caption.copyWith(
              color: context.colors.onSurfaceMuted,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: context.text.bodyEmphasis,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}