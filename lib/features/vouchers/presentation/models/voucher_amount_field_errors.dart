import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/network/api/auth_api_exception.dart';

/// Inline amount-field message for voucher save 422s (when non-null).
String? voucherSaveAmountFieldError(
  AppLocalizations l10n,
  AuthApiException error,
) {
  if (error.isRefundExceedsBalance) return l10n.voucherRefundExceedsBalance;
  if (error.isReturnExceedsOriginal) return l10n.voucherReturnAmountExceedsMax;
  return null;
}