import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/presentation/sheets/voucher_original_picker_sheet.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('search matches item, provider, notes, and amounts', () {
    final row = OriginalVoucherPickerRow(
      voucher: AppVoucher(
        id: 'v1',
        clientId: 'c1',
        type: 'spend',
        amountMinor: 12_500,
        voucherDate: DateTime(2026, 1, 3),
        method: 'cash',
        itemName: 'سباكة',
        providerName: 'مورد الأدوات',
        description: 'شحن موقع',
      ),
      returnableMinor: 5_000,
    );

    expect(originalVoucherPickerRowMatchesQuery(row, 'سباكة', 'ar'), isTrue);
    expect(
      originalVoucherPickerRowMatchesQuery(row, 'مورد', 'ar'),
      isTrue,
    );
    expect(
      originalVoucherPickerRowMatchesQuery(row, 'موقع', 'ar'),
      isTrue,
    );
    expect(originalVoucherPickerRowMatchesQuery(row, '125', 'en'), isTrue);
    expect(originalVoucherPickerRowMatchesQuery(row, 'zzz', 'ar'), isFalse);
  });
}