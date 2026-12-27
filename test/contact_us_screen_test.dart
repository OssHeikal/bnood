import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/features/auth/auth_controller.dart';
import 'package:bnood/features/auth/auth_state.dart';
import 'package:bnood/features/contact/data/contact_api.dart';
import 'package:bnood/features/contact/data/contact_info.dart';
import 'package:bnood/features/contact/data/contact_providers.dart';
import 'package:bnood/features/contact/presentation/screens/contact_us_screen.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _GuestAuth extends AuthController {
  @override
  AuthState build() => const AuthState(
        bootstrapStatus: AuthBootstrapStatus.unauthenticated,
        bootstrapStarted: true,
      );
}

class _FakeContactApi extends ContactApi {
  _FakeContactApi({this.onSubmit});

  final void Function(String name, String mobile, String message)? onSubmit;
  var submitCount = 0;

  @override
  Future<ContactInfo> fetchInfo() async => ContactInfo.defaults;

  @override
  Future<void> submitContact({
    required String name,
    required String mobile,
    required String message,
  }) async {
    submitCount++;
    onSubmit?.call(name, mobile, message);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Widget wrap(Widget child, {List<Override> overrides = const []}) {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(_GuestAuth.new),
        ...overrides,
      ],
      child: MaterialApp(
        theme: AppFoundationTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: BotToastInit(),
        home: child,
      ),
    );
  }

  testWidgets('shows validation and submits contact form', (tester) async {
    final api = _FakeContactApi();
    await tester.pumpWidget(
      wrap(
        const ContactUsScreen(),
        overrides: [contactApiProvider.overrideWithValue(api)],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Facebook'), findsOneWidget);

    await tester.tap(find.text('Send'));
    await tester.pump();

    expect(find.text('Fill in this field to continue.'), findsWidgets);

    await tester.enterText(find.byType(TextField).at(0), 'Osama');
    await tester.enterText(find.byType(TextField).at(1), '01012345678');
    await tester.enterText(find.byType(TextField).at(2), 'Need help');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(api.submitCount, 1);
  });
}