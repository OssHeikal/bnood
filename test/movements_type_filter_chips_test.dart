import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/widgets/movements_type_filter_chips.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('type filters render as horizontal chips in one row', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppFoundationTheme.light(),
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: MovementsTypeFilterChips(
            selected: VoucherListTypeFilter.all,
            onSelected: _noop,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('الكل'), findsOneWidget);
    expect(find.text('استلام'), findsOneWidget);
    expect(find.text('صرف'), findsOneWidget);
    expect(find.text('مرتجع'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(find.byType(Row), findsWidgets);
  });
}

void _noop(VoucherListTypeFilter _) {}