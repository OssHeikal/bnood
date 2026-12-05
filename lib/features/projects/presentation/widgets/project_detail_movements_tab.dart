import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/clients/presentation/models/client_voucher_movement_lines.dart';
import 'package:bnood/features/clients/presentation/widgets/interactive_movement_card.dart';
import '../../../../core/domain/formatting/see_all_label.dart';
import '../../../../core/ui/widgets/app_detail_tab_footer.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/widgets/movements_type_filter_chips.dart';
import 'package:bnood/l10n/app_localizations.dart';

class ProjectDetailMovementsTab extends ConsumerStatefulWidget {
  const ProjectDetailMovementsTab({
    super.key,
    required this.clientId,
    required this.projectId,
    required this.localeCode,
    required this.mutationsEnabled,
    required this.hideAmount,
    required this.movementsCount,
    required this.fallbackLines,
    this.includeFooter = true,
  });

  final String clientId;
  final String projectId;
  final String localeCode;
  final bool mutationsEnabled;
  final bool hideAmount;
  final int movementsCount;
  final List<ClientDetailMovementLine> fallbackLines;
  final bool includeFooter;

  @override
  ConsumerState<ProjectDetailMovementsTab> createState() =>
      _ProjectDetailMovementsTabState();
}

class _ProjectDetailMovementsTabState
    extends ConsumerState<ProjectDetailMovementsTab> {
  VoucherListTypeFilter _typeFilter = VoucherListTypeFilter.all;
  late Future<List<ClientDetailMovementLine>> _linesFuture;

  @override
  void initState() {
    super.initState();
    _linesFuture = _loadLines();
  }

  Future<List<ClientDetailMovementLine>> _loadLines() async {
    if (_typeFilter == VoucherListTypeFilter.all) {
      return widget.fallbackLines;
    }
    final page = await ref
        .read(vouchersRepositoryProvider)
        .listClientVouchers(
          clientId: widget.clientId,
          type: _typeFilter.queryParam,
          page: 1,
          perPage: 5,
        );
    return movementLinesFromVouchers(
      page.items,
      projectId: widget.projectId,
    );
  }

  void _onTypeSelected(VoucherListTypeFilter next) {
    if (next == _typeFilter) return;
    setState(() {
      _typeFilter = next;
      _linesFuture = _loadLines();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<List<ClientDetailMovementLine>>(
      future: _linesFuture,
      builder: (context, snapshot) {
        final lines = snapshot.data ?? widget.fallbackLines;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MovementsTypeFilterChips(
              selected: _typeFilter,
              onSelected: _onTypeSelected,
            ),
            AppSize.spaceMD.gap,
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
                  localeCode: widget.localeCode,
                  mutationsEnabled: widget.mutationsEnabled,
                  hideAmount: widget.hideAmount,
                  ledgerClientId: widget.clientId,
                ),
              ],
            if (widget.includeFooter) ...[
              AppSize.spaceXL.gap,
              AppDetailTabFooter(
                seeAllLabel: seeAllLabelWithCount(l10n, widget.movementsCount),
                onSeeAll: () =>
                    context.push('/clients/${widget.clientId}/movements'),
                seeAllEnabled: true,
                seeAllKey: const Key('project_detail_tab_see_all_movements'),
              ),
            ],
          ],
        );
      },
    );
  }
}
