int maxReturnableAmountMinor({
  required int originalAmountMinor,
  required Iterable<int> linkedReturnAmounts,
}) {
  final returned = linkedReturnAmounts.fold<int>(0, (sum, value) => sum + value);
  final remaining = originalAmountMinor - returned;
  return remaining < 0 ? 0 : remaining;
}