import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/formatting/see_all_label.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_detail_tab_footer.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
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
        SegmentedButton<ProjectDetailProvidersSegment>(
          segments: [
            ButtonSegment(
              value: ProjectDetailProvidersSegment.all,
              label: Text(l10n.projectDetailProvidersSegmentAll),
            ),
            ButtonSegment(
              value: ProjectDetailProvidersSegment.suppliers,
              label: Text(l10n.projectDetailProvidersSegmentSuppliers),
            ),
            ButtonSegment(
              value: ProjectDetailProvidersSegment.craftsmen,
              label: Text(l10n.projectDetailProvidersSegmentCraftsmen),
            ),
          ],
          selected: {_segment},
          onSelectionChanged: widget.mutationsEnabled
              ? (selection) {
                  setState(() => _segment = selection.first);
                }
              : null,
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