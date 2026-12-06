import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/features/clients/presentation/models/client_movements_filters.dart';
import 'package:bnood/features/clients/presentation/widgets/client_movements_filter_bar.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('type chip shows label and applied type name', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppFoundationTheme.light(),
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeFoundationScope(
          child: Scaffold(
            body: ClientMovementsFilterBar(
              searchController: controller,
              filters: const ClientMovementsFilters(
                typeFilter: VoucherListTypeFilter.spend,
              ),
              onOpenSort: () {},
              onOpenType: () {},
              onOpenItem: () {},
              onOpenDate: () {},
              onClearAll: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('صرف'), findsOneWidget);
    expect(find.text('النوع'), findsNothing);
  });

}