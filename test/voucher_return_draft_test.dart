import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('spend_return manual vs linked derives field visibility flags', () {
    const manual = VoucherDraft(kind: AppVoucherTypes.spendReturn);
    expect(manual.isSpendReturnManual, isTrue);
    expect(manual.hasLinkedOriginal, isFalse);

    const linked = VoucherDraft(
      kind: AppVoucherTypes.spendReturn,
      originalVoucherId: 'orig',
      originalVoucherAmountMinor: 500,
    );
    expect(linked.isSpendReturnManual, isFalse);
    expect(linked.hasLinkedOriginal, isTrue);
  });
}