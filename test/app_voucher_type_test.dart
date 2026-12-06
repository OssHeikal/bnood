import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/domain/voucher_return_amount.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_movement_presentation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppVoucherTypes', () {
    test('parses spend_return and client_refund', () {
      final spendReturn = AppVoucher.fromDataJson({
        'id': '1',
        'client_id': 'c',
        'type': 'spend_return',
        'amount': 100,
        'date': '2026-01-01',
        'payment_method': 'cash',
        'is_return': true,
        'original_voucher_id': 'spend1',
      });
      expect(spendReturn.isReturnVoucher, isTrue);
      expect(spendReturn.originalVoucherId, 'spend1');

      final refund = AppVoucher.fromDataJson({
        'id': '2',
        'client_id': 'c',
        'type': 'client_refund',
        'amount': 50,
        'date': '2026-01-02',
        'payment_method': 'transfer',
      });
      expect(refund.isReturnVoucher, isTrue);
    });

    test('unknown type string is preserved without throwing', () {
      final unknown = AppVoucher.fromDataJson({
        'id': '3',
        'client_id': 'c',
        'type': 'future_kind',
        'amount': 1,
        'date': '2026-01-03',
        'payment_method': 'cash',
      });
      expect(unknown.type, 'future_kind');
      expect(VoucherMovementPresentation.forKind(unknown.type).isReturn, isFalse);
    });
  });

  group('VoucherListTypeFilter', () {
    test('return filter maps to return query param', () {
      expect(
        VoucherListTypeFilter.returns.queryParam,
        AppVoucherTypes.listFilterReturn,
      );
    });

    test('fromQueryParam round-trips API values', () {
      expect(
        VoucherListTypeFilterApi.fromQueryParam(AppVoucherTypes.receive)
            .queryParam,
        AppVoucherTypes.receive,
      );
      expect(
        VoucherListTypeFilterApi.fromQueryParam('unknown').queryParam,
        isNull,
      );
    });
  });

  group('clientRefundCapMinor', () {
    test('uses balance only when no original cap', () {
      expect(
        clientRefundCapMinor(clientRemainingMinor: 300, editSelfAmountMinor: 50),
        350,
      );
    });

    test('min of original returnable and balance on edit', () {
      expect(
        clientRefundCapMinor(
          clientRemainingMinor: 100,
          originalReturnableMinor: 500,
          editSelfAmountMinor: 80,
        ),
        180,
      );
      expect(
        clientRefundCapMinor(
          clientRemainingMinor: 400,
          originalReturnableMinor: 200,
          editSelfAmountMinor: 0,
        ),
        200,
      );
    });
  });

  group('maxReturnableAmountMinor', () {
    test('subtracts linked returns and floors at zero', () {
      expect(
        maxReturnableAmountMinor(
          originalAmountMinor: 500,
          linkedReturnAmounts: [100, 200],
        ),
        200,
      );
      expect(
        maxReturnableAmountMinor(
          originalAmountMinor: 500,
          linkedReturnAmounts: [600],
        ),
        0,
      );
    });
  });
}