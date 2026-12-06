int maxReturnableAmountMinor({
  required int originalAmountMinor,
  required Iterable<int> linkedReturnAmounts,
}) {
  final returned = linkedReturnAmounts.fold<int>(0, (sum, value) => sum + value);
  final remaining = originalAmountMinor - returned;
  return remaining < 0 ? 0 : remaining;
}

/// Cap for [AppVoucherTypes.clientRefund] in minor units.
///
/// [editSelfAmountMinor] is added to [clientRemainingMinor] when editing so the
/// current voucher amount is not counted against the client balance twice.
int clientRefundCapMinor({
  required int clientRemainingMinor,
  int? originalReturnableMinor,
  int editSelfAmountMinor = 0,
}) {
  final balanceCap = clientRemainingMinor + editSelfAmountMinor;
  final safeBalance = balanceCap < 0 ? 0 : balanceCap;
  if (originalReturnableMinor == null) return safeBalance;
  return originalReturnableMinor < safeBalance
      ? originalReturnableMinor
      : safeBalance;
}