import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_pressable.dart';

/// Compact horizontal type filter for the full movements list (`?type=`).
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
    final colors = context.colors;
    final options = <(VoucherListTypeFilter, String)>[
      (VoucherListTypeFilter.all, l10n.movementsTypeFilterAll),
      (VoucherListTypeFilter.receive, l10n.receive),
      (VoucherListTypeFilter.spend, l10n.spend),
      (VoucherListTypeFilter.returns, l10n.voucherReturnTab),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSize.spaceSM),
            _TypeChip(
              label: options[i].$2,
              selected: selected == options[i].$1,
              accentColor: _accentFor(options[i].$1, colors),
              onTap: () => onSelected(options[i].$1),
            ),
          ],
        ],
      ),
    );
  }

  static Color? _accentFor(VoucherListTypeFilter filter, AppColors colors) {
    switch (filter) {
      case VoucherListTypeFilter.all:
        return null;
      case VoucherListTypeFilter.receive:
        return colors.receive;
      case VoucherListTypeFilter.spend:
        return colors.spend;
      case VoucherListTypeFilter.returns:
        return colors.primary;
    }
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.accentColor,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? accentColor;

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
          constraints: const BoxConstraints(
            minHeight: AppSize.buttonHeightSmall,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceMD),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (accentColor != null) ...[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: selected ? colors.onPrimary : accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSize.spaceSM),
                ],
                Text(
                  label,
                  style: text.bodyEmphasis.copyWith(
                    color: selected ? colors.onPrimary : colors.onSurfaceMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}