import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bnood/features/home/data/home_riverpod.dart';
import 'package:bnood/features/home/presentation/providers/home_dashboard_providers.dart';

/// Refreshes home dashboard totals and section previews after ledger mutations.
void refreshHomeDashboardSummaries(WidgetRef ref) {
  ref.read(homeRepositoryProvider).invalidateDashboard();
  ref.read(homeTotalsProvider.notifier).refreshSilently();
  ref.read(homeClientBalancesProvider.notifier).refreshSilently();
  ref.read(homeActiveProjectsProvider.notifier).refreshSilently();
  ref.read(homeSupplierSpendsProvider.notifier).refreshSilently();
  ref.read(homeCraftsmenProvider.notifier).refreshSilently();
  ref.read(homeSuppliersProvider.notifier).refreshSilently();
}