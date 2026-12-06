import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_edit_overflow_actions.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppLocalizations l10n;

  setUp(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('ar'));
  });

  test('create draft yields no overflow actions', () {
    final actions = buildVoucherEditOverflowActions(
      l10n: l10n,
      draft: const VoucherDraft(kind: AppVoucherTypes.spend),
      onDelete: () {},
      onLinkedReturn: (_) {},
    );
    expect(actions, isEmpty);
  });

  test('editing spend has return and delete', () {
    final actions = buildVoucherEditOverflowActions(
      l10n: l10n,
      draft: const VoucherDraft(
        kind: AppVoucherTypes.spend,
        editingTransactionId: 'v1',
      ),
      onDelete: () {},
      onLinkedReturn: (_) {},
    );
    expect(actions.length, 2);
    expect(actions.first.label, l10n.voucherPartialSpendReturn);
    expect(actions.last.label, l10n.delete);
    expect(actions.last.destructive, isTrue);
  });

  test('editing receive has client refund and delete', () {
    final actions = buildVoucherEditOverflowActions(
      l10n: l10n,
      draft: const VoucherDraft(
        kind: AppVoucherTypes.receive,
        editingTransactionId: 'v1',
      ),
      onDelete: () {},
      onLinkedReturn: (_) {},
    );
    expect(actions.length, 2);
    expect(actions.first.label, l10n.voucherPartialClientRefund);
  });

  test('editing return voucher has delete only', () {
    final actions = buildVoucherEditOverflowActions(
      l10n: l10n,
      draft: const VoucherDraft(
        kind: AppVoucherTypes.spendReturn,
        editingTransactionId: 'v1',
      ),
      onDelete: () {},
      onLinkedReturn: (_) {},
    );
    expect(actions.length, 1);
    expect(actions.single.label, l10n.delete);
  });
}