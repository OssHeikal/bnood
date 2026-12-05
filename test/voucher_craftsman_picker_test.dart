import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/core/ui/widgets/entity_picker_page.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('empty craftsman picker shows create new action', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppFoundationTheme.light(),
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeFoundationScope(
          child: EntityPickerPage(
          title: 'صنايعي',
          entries: const [],
          onCreateRoute: () => const SizedBox(key: Key('create_route')),
          emptyTitle: 'لا يوجد صنايعية',
          emptyDescription: 'أضف من الدليل',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('إنشاء جديد'), findsOneWidget);
    await tester.tap(find.text('إنشاء جديد'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('create_route')), findsOneWidget);
  });
}