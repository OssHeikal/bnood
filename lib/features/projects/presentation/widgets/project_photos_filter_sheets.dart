import 'package:flutter/material.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/bounded_sheet_navigator.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../core/ui/widgets/custom_bottom_sheet.dart';
import '../../../../core/ui/widgets/sheet_drag_handle.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/item_api_record.dart';
import '../../../items/presentation/widgets/item_semantic_icon.dart';

void _closeSheet<T>(BuildContext context, T value) {
  Navigator.of(context).pop(value);
}

Future<T?> _showPhotoFilterSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder body,
}) {
  return CustomBottomSheet.show<T>(
    context: context,
    title: null,
    nestedNavigator: false,
    builder: (ctx) => _PhotoFilterSheetScaffold(title: title, child: body(ctx)),
  );
}

class _PhotoFilterSheetScaffold extends StatelessWidget {
  const _PhotoFilterSheetScaffold({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = context.text;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: AppSize.spaceSM),
          child: SheetDragHandle(),
        ),
        AppSize.spaceMD.gap,
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSize.screenPadding,
          ),
          child: Text(title, style: text.title),
        ),
        AppSize.spaceMD.gap,
        child,
      ],
    );
  }
}

class ProjectPhotosItemPickResult {
  const ProjectPhotosItemPickResult({this.itemId, this.itemName});

  final String? itemId;
  final String? itemName;
}

Future<ProjectPhotosItemPickResult?> showProjectPhotosItemSheet(
  BuildContext context, {
  required List<CatalogItem> items,
  String? currentItemId,
}) {
  final l10n = AppLocalizations.of(context);
  return _showPhotoFilterSheet<ProjectPhotosItemPickResult>(
    context,
    title: l10n.movementsFilterItem,
    body: (ctx) => _ItemSheetBody(items: items, currentItemId: currentItemId),
  );
}

class _ItemSheetBody extends StatelessWidget {
  const _ItemSheetBody({required this.items, this.currentItemId});

  final List<CatalogItem> items;
  final String? currentItemId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sorted = [...items]..sort((a, b) => a.name.compareTo(b.name));

    return _FilterOptionsList(
      children: [
        _FilterSheetOption(
          label: l10n.movementsFilterAllItems,
          selected: currentItemId == null,
          onTap: () =>
              _closeSheet(context, const ProjectPhotosItemPickResult()),
        ),
        for (final item in sorted)
          _FilterSheetOption(
            label: item.name,
            selected: currentItemId == item.id,
            leading: _ItemFilterIcon(
              iconKey: item.iconKey,
              colorKey: item.colorKey,
            ),
            onTap: () => _closeSheet(
              context,
              ProjectPhotosItemPickResult(itemId: item.id, itemName: item.name),
            ),
          ),
        if (currentItemId != null) ...[
          AppSize.spaceMD.gap,
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSize.screenPadding,
            ),
            child: AppButton(
              text: l10n.movementsClearFilter,
              style: AppButtonStyle.text,
              onPressed: () =>
                  _closeSheet(context, const ProjectPhotosItemPickResult()),
            ),
          ),
        ],
        AppSize.spaceMD.gap,
      ],
    );
  }
}

class ProjectPhotosStagePickResult {
  const ProjectPhotosStagePickResult({this.stage});

  final String? stage;
}

Future<ProjectPhotosStagePickResult?> showProjectPhotosStageSheet(
  BuildContext context, {
  String? currentStage,
}) {
  final l10n = AppLocalizations.of(context);
  return _showPhotoFilterSheet<ProjectPhotosStagePickResult>(
    context,
    title: l10n.projectPhotosFilterStage,
    body: (ctx) => _StageSheetBody(currentStage: currentStage),
  );
}

class _StageSheetBody extends StatelessWidget {
  const _StageSheetBody({this.currentStage});

  final String? currentStage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <(String?, String)>[
      (null, l10n.projectPhotosStageAll),
      ('before', l10n.projectPhotoStageBefore),
      ('during', l10n.projectPhotoStageDuring),
      ('after', l10n.projectPhotoStageAfter),
    ];

    return _FilterOptionsList(
      children: [
        for (final option in options)
          _FilterSheetOption(
            label: option.$2,
            selected: currentStage == option.$1,
            onTap: () => _closeSheet(
              context,
              ProjectPhotosStagePickResult(stage: option.$1),
            ),
          ),
        if (currentStage != null) ...[
          AppSize.spaceMD.gap,
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSize.screenPadding,
            ),
            child: AppButton(
              text: l10n.movementsClearFilter,
              style: AppButtonStyle.text,
              onPressed: () =>
                  _closeSheet(context, const ProjectPhotosStagePickResult()),
            ),
          ),
        ],
        AppSize.spaceMD.gap,
      ],
    );
  }
}

class _ItemFilterIcon extends StatelessWidget {
  const _ItemFilterIcon({required this.iconKey, required this.colorKey});

  final String iconKey;
  final String colorKey;

  @override
  Widget build(BuildContext context) {
    final accent = itemSemanticAccentColor(colorKey);
    return Material(
      color: accent.withValues(alpha: 0.15),
      shape: AppShape.superellipse(radius: AppSize.radiusSM),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: AppSize.statIconBox,
        height: AppSize.statIconBox,
        child: Center(
          child: itemSemanticIconWidget(
            iconKey: iconKey,
            color: accent,
            size: AppSize.iconSmall,
          ),
        ),
      ),
    );
  }
}

class _FilterOptionsList extends StatelessWidget {
  const _FilterOptionsList({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        SheetContentBounds.viewportCap(MediaQuery.of(context)) * 0.55;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: AppSize.screenPadding),
        children: children,
      ),
    );
  }
}

class _FilterSheetOption extends StatelessWidget {
  const _FilterSheetOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.leading,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSize.spaceSM),
      child: AppPressable(
        onPressed: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSize.spaceMD,
            vertical: AppSize.spaceMD,
          ),
          decoration: BoxDecoration(
            color: selected ? colors.primaryTint : colors.surface,
            borderRadius: BorderRadius.circular(AppSize.radiusSM),
            border: Border.all(
              color: selected
                  ? colors.primary.withValues(alpha: 0.35)
                  : colors.outlineSubtle,
            ),
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: AppSize.spaceMD),
              ],
              Expanded(
                child: Text(
                  label,
                  style: text.bodyEmphasis.copyWith(
                    color: selected ? colors.primaryOnTint : colors.onSurface,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle,
                  color: colors.primary,
                  size: AppSize.iconCompact,
                ),
            ],
          ),
        ),
      ),
    );
  }
}