import 'package:bnood/core/domain/ledger/ledger_entities.dart';
import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/clients/presentation/widgets/client_movement_card.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

ClientDetailMovementLine _line(String kind) {
  return ClientDetailMovementLine(
    transaction: Transaction(
      id: 'tx',
      workspaceId: 'ws',
      projectId: 'p1',
      kind: kind,
      amountPiastres: 10000,
      date: DateTime.utc(2026, 1, 1),
      method: 'cash',
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    ),
    usesRemoteMinorUnits: true,
  );
}

void main() {
  testWidgets('return movement shows مرتجع badge in AR', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppFoundationTheme.light(),
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ClientMovementCard(
            line: _line(AppVoucherTypes.spendReturn),
            localeCode: 'ar',
          ),
        ),
      ),
    );

    expect(find.text('مرتجع'), findsOneWidget);
  });
}