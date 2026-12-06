import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/clients/presentation/widgets/interactive_movement_card.dart';
import '../../../../core/domain/formatting/see_all_label.dart';
import '../../../../core/ui/widgets/app_detail_tab_footer.dart';
import 'package:bnood/l10n/app_localizations.dart';

/// Latest movements preview on project detail (all types; no type filter).
class ProjectDetailMovementsTab extends StatelessWidget {
  const ProjectDetailMovementsTab({
    super.key,
    required this.clientId,
    required this.localeCode,
    required this.mutationsEnabled,
    required this.hideAmount,
    required this.movementsCount,
    required this.lines,
    this.includeFooter = true,
  });

  final String clientId;
  final String localeCode;
  final bool mutationsEnabled;
  final bool hideAmount;
  final int movementsCount;
  final List<ClientDetailMovementLine> lines;
  final bool includeFooter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (lines.isEmpty)
          AppCard(
            child: AppFallback.section(
              icon: Icons.receipt_long_outlined,
              title: l10n.clientDetailNoMovements,
            ),
          )
        else
          for (var i = 0; i < lines.length; i++) ...[
            if (i > 0) AppSize.spaceMD.gap,
            InteractiveMovementCard(
              line: lines[i],
              localeCode: localeCode,
              mutationsEnabled: mutationsEnabled,
              hideAmount: hideAmount,
              ledgerClientId: clientId,
            ),
          ],
        if (includeFooter) ...[
          AppSize.spaceXL.gap,
          AppDetailTabFooter(
            seeAllLabel: seeAllLabelWithCount(l10n, movementsCount),
            onSeeAll: () => context.push('/clients/$clientId/movements'),
            seeAllEnabled: true,
            seeAllKey: const Key('project_detail_tab_see_all_movements'),
          ),
        ],
      ],
    );
  }
}