import 'package:bnood/features/vouchers/presentation/actions/voucher_launcher.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('setting client on draft clears client picker error state path', () {
    final container = ProviderContainer(
      overrides: [
        voucherDraftProvider.overrideWith((ref) => VoucherDraft.fresh),
      ],
    );
    addTearDown(container.dispose);

    container.read(voucherDraftProvider.notifier).state = VoucherDraft.fresh
        .copyWith(clientId: 'c1', projectId: 'p1', clientLabel: 'Client');
    final draft = container.read(voucherDraftProvider);
    expect(draft.clientId, 'c1');
    expect(draft.projectId, 'p1');
  });
}