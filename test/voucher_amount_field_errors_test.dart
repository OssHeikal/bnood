import 'package:bnood/core/network/api/auth_api_exception.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_amount_field_errors.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('maps refund and return cap 422 codes to amount errors', (
    tester,
  ) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(
      voucherSaveAmountFieldError(
        l10n,
        AuthApiException(
          statusCode: 422,
          message: 'x',
          code: 'refund_exceeds_balance',
        ),
      ),
      l10n.voucherRefundExceedsBalance,
    );
    expect(
      voucherSaveAmountFieldError(
        l10n,
        AuthApiException(
          statusCode: 422,
          message: 'x',
          code: 'return_exceeds_original',
        ),
      ),
      l10n.voucherReturnAmountExceedsMax,
    );
  });
}