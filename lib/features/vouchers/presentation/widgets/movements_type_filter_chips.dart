import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../../core/services/config/extensions/text_style_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';

class MovementsTypeFilterChips extends StatelessWidget {
  const MovementsTypeFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final VoucherListTypeFilter selected;
  final ValueChanged<VoucherListTypeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <(VoucherListTypeFilter, String)>[
      (VoucherListTypeFilter.all, l10n.movementsTypeFilterAll),
      (VoucherListTypeFilter.receive, l10n.receive),
      (VoucherListTypeFilter.spend, l10n.spend),
      (VoucherListTypeFilter.returns, l10n.voucherReturnTab),
    ];
    return Wrap(
      spacing: AppSize.spaceSM,
      runSpacing: AppSize.spaceSM,
      children: [
        for (final option in options)
          _TypeChip(
            label: option.$2,
            selected: selected == option.$1,
            onTap: () => onSelected(option.$1),
          ),
      ],
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    return Material(
      color: selected ? colors.primary : colors.surface,
      shape: AppShape.superellipse(radius: AppSize.radiusSM),
      clipBehavior: Clip.antiAlias,
      child: AppPressable(
        onPressed: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSize.buttonHeightSmall),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceMD),
            child: Center(
              child: Text(
                label,
                style: text.bodyEmphasis.copyWith(
                  color: selected ? colors.onPrimary : colors.onSurfaceMuted,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}