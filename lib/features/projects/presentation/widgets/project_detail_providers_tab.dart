import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/formatting/display_digits.dart';
import '../../../../core/domain/formatting/see_all_label.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_detail_tab_footer.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_craftsman_row.dart';

enum ProjectDetailProvidersSegment { all, suppliers, craftsmen }

class ProjectDetailProvidersTab extends StatefulWidget {
  const ProjectDetailProvidersTab({
    super.key,
    required this.clientId,
    required this.data,
    required this.localeCode,
    required this.mutationsEnabled,
    required this.onAssignCraftsmen,
    required this.onAssignSuppliers,
  });

  final String clientId;
  final ClientDetailSnapshot data;
  final String localeCode;
  final bool mutationsEnabled;
  final VoidCallback onAssignCraftsmen;
  final VoidCallback onAssignSuppliers;

  @override
  State<ProjectDetailProvidersTab> createState() =>
      _ProjectDetailProvidersTabState();
}

class _ProjectDetailProvidersTabState extends State<ProjectDetailProvidersTab> {
  ProjectDetailProvidersSegment _segment = ProjectDetailProvidersSegment.all;

  int get _craftsmenTotal =>
      widget.data.craftsmenCount ?? widget.data.craftsmanPreviews.length;

  int get _suppliersTotal =>
      widget.data.suppliersCount ?? widget.data.supplierPreviews.length;

  int get _allTotal => _craftsmenTotal + _suppliersTotal;

  static String _chipLabel(String label, int count) {
    if (count <= 0) return label;
    return '$label ${DisplayDigits.formatInteger(count)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.text;
    final showCraftsmen = _segment != ProjectDetailProvidersSegment.suppliers;
    final showSuppliers = _segment != ProjectDetailProvidersSegment.craftsmen;

    final craftsmenSeeAll = seeAllLabelWithCount(
      l10n,
      sectionSeeAllCount(
        total: widget.data.craftsmenCount,
        visibleLength: widget.data.craftsmanPreviews.length,
      ),
    );
    final suppliersSeeAll = seeAllLabelWithCount(
      l10n,
      sectionSeeAllCount(
        total: widget.data.suppliersCount,
        visibleLength: widget.data.supplierPreviews.length,
      ),
    );

    Widget? footer;
    if (_segment == ProjectDetailProvidersSegment.craftsmen) {
      footer = AppDetailTabFooter(
        seeAllLabel: craftsmenSeeAll,
        onSeeAll: () => context.push('/clients/${widget.clientId}/craftsmen'),
        seeAllEnabled: widget.mutationsEnabled,
        seeAllKey: const Key('project_detail_tab_see_all_craftsmen'),
      );
    } else if (_segment == ProjectDetailProvidersSegment.suppliers) {
      footer = AppDetailTabFooter(
        seeAllLabel: suppliersSeeAll,
        onSeeAll: () => context.push('/clients/${widget.clientId}/suppliers'),
        seeAllEnabled: widget.mutationsEnabled,
        seeAllKey: const Key('project_detail_tab_see_all_suppliers'),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Wrap(
            spacing: AppSize.spaceSM,
            runSpacing: AppSize.spaceSM,
            children: [
              _ProviderFilterChip(
                key: const Key('project_detail_providers_filter_all'),
                label: _chipLabel(l10n.projectDetailProvidersSegmentAll, _allTotal),
                selected: _segment == ProjectDetailProvidersSegment.all,
                onTap: () => setState(
                  () => _segment = ProjectDetailProvidersSegment.all,
                ),
              ),
              _ProviderFilterChip(
                key: const Key('project_detail_providers_filter_suppliers'),
                label: _chipLabel(
                  l10n.projectDetailProvidersSegmentSuppliers,
                  _suppliersTotal,
                ),
                selected: _segment == ProjectDetailProvidersSegment.suppliers,
                onTap: () => setState(
                  () => _segment = ProjectDetailProvidersSegment.suppliers,
                ),
              ),
              _ProviderFilterChip(
                key: const Key('project_detail_providers_filter_craftsmen'),
                label: _chipLabel(
                  l10n.projectDetailProvidersSegmentCraftsmen,
                  _craftsmenTotal,
                ),
                selected: _segment == ProjectDetailProvidersSegment.craftsmen,
                onTap: () => setState(
                  () => _segment = ProjectDetailProvidersSegment.craftsmen,
                ),
              ),
            ],
          ),
        ),
        AppSize.spaceMD.gap,
        if (showCraftsmen) ...[
          Text(l10n.craftsmen, style: text.sectionTitle),
          AppSize.spaceSM.gap,
          _providerBlock(
            previews: widget.data.craftsmanPreviews,
            emptyTitle: l10n.clientDetailNoCraftsmen,
            emptyDescription: l10n.clientDetailCraftsmenEmptyDescription,
            assignLabel: l10n.assignCraftsmen,
            onAssign: widget.onAssignCraftsmen,
          ),
          if (showSuppliers) AppSize.spaceXL.gap,
        ],
        if (showSuppliers) ...[
          Text(l10n.suppliers, style: text.sectionTitle),
          AppSize.spaceSM.gap,
          _providerBlock(
            previews: widget.data.supplierPreviews,
            emptyTitle: l10n.clientDetailNoSuppliers,
            emptyDescription: l10n.clientDetailSuppliersEmptyDescription,
            assignLabel: l10n.assignSuppliers,
            onAssign: widget.onAssignSuppliers,
          ),
        ],
        if (footer != null) ...[
          AppSize.spaceXL.gap,
          footer,
        ],
      ],
    );
  }

  Widget _providerBlock({
    required List<ClientCraftsmanPreviewRow> previews,
    required String emptyTitle,
    required String emptyDescription,
    required String assignLabel,
    required VoidCallback onAssign,
  }) {
    if (previews.isEmpty) {
      return AppCard(
        child: AppFallback.section(
          icon: Icons.group_outlined,
          title: emptyTitle,
          description: emptyDescription,
          actions: [
            if (widget.mutationsEnabled)
              AppFallbackAction(
                label: assignLabel,
                onPressed: onAssign,
                role: AppFallbackActionRole.tertiary,
              ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < previews.length; i++) ...[
          if (i > 0) AppSize.spaceMD.gap,
          ClientDetailCraftsmanRow(
            preview: previews[i],
            localeCode: widget.localeCode,
          ),
        ],
      ],
    );
  }
}

class _ProviderFilterChip extends StatelessWidget {
  const _ProviderFilterChip({
    super.key,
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
      shape: AppShape.superellipse(
        radius: AppSize.radiusSM,
        side: selected
            ? BorderSide.none
            : BorderSide(color: colors.outlineSubtle),
      ),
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
                if (selected) ...[
                  Icon(Icons.check, size: 16, color: colors.onPrimary),
                  const SizedBox(width: AppSize.spaceXS),
                ],
                Text(
                  label,
                  style: text.bodyEmphasis.copyWith(
                    color:
                        selected ? colors.onPrimary : colors.onSurfaceMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}