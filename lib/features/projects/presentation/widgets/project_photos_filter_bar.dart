import 'package:flutter/material.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../l10n/app_localizations.dart';

class ProjectPhotosFilterBar extends StatelessWidget {
  const ProjectPhotosFilterBar({
    super.key,
    required this.itemLabel,
    required this.stageLabel,
    required this.itemApplied,
    required this.stageApplied,
    required this.onOpenItem,
    required this.onOpenStage,
    required this.onClearItem,
    required this.onClearStage,
    this.onClearAll,
    this.showClearAll = false,
  });

  final String itemLabel;
  final String stageLabel;
  final bool itemApplied;
  final bool stageApplied;
  final VoidCallback onOpenItem;
  final VoidCallback onOpenStage;
  final VoidCallback onClearItem;
  final VoidCallback onClearStage;
  final VoidCallback? onClearAll;
  final bool showClearAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: AppSize.spaceSM,
          runSpacing: AppSize.spaceSM,
          children: [
            _FilterChip(
              label: itemLabel,
              applied: itemApplied,
              onTap: onOpenItem,
              onClear: itemApplied ? onClearItem : null,
            ),
            _FilterChip(
              label: stageLabel,
              applied: stageApplied,
              onTap: onOpenStage,
              onClear: stageApplied ? onClearStage : null,
            ),
          ],
        ),
        if (showClearAll && onClearAll != null) ...[
          AppSize.spaceSM.gap,
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppPressable(
              onPressed: onClearAll,
              child: Text(
                l10n.movementsClearFilters,
                style: context.text.bodyEmphasis.copyWith(
                  color: context.colors.primary,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.applied,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final bool applied;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    return Material(
      color: applied ? colors.primary : colors.surface,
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
                Flexible(
                  child: Text(
                    label,
                    style: text.bodyEmphasis.copyWith(
                      color: applied ? colors.onPrimary : colors.onSurfaceMuted,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (applied && onClear != null) ...[
                  const SizedBox(width: AppSize.spaceXS),
                  AppPressable(
                    onPressed: onClear,
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: applied ? colors.onPrimary : colors.onSurfaceMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}