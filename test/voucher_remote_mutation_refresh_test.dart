import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_remote_mutation.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('providerIdForVoucherMutationRefresh', () {
    test('spend return with supplier refreshes provider payee', () {
      expect(
        providerIdForVoucherMutationRefresh(
          const VoucherDraft(
            kind: AppVoucherTypes.spendReturn,
            expenseType: 'materials',
            supplierId: 'sup-1',
          ),
        ),
        'sup-1',
      );
    });

    test('client refund has no provider payee', () {
      expect(
        providerIdForVoucherMutationRefresh(
          const VoucherDraft(kind: AppVoucherTypes.clientRefund),
        ),
        isNull,
      );
    });

    test('receive has no provider payee', () {
      expect(
        providerIdForVoucherMutationRefresh(
          const VoucherDraft(kind: AppVoucherTypes.receive),
        ),
        isNull,
      );
    });
  });
}