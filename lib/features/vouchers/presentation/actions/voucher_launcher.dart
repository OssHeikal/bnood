import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:bnood/features/subscription/presentation/actions/subscription_gates.dart';
import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_return_flow.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft_enrich_remote.dart';
import 'package:bnood/features/vouchers/presentation/screens/voucher_screen.dart';
import 'package:bnood/features/providers/data/app_provider_record.dart';

final voucherDraftProvider = StateProvider<VoucherDraft>(
  (ref) => VoucherDraft.fresh,
);

class VoucherLauncher {
  /// Home satellite `+` ([FloatingShellDock.onVoucher] → [openFresh]): spend (صرف) by default.
  static VoucherDraft draftForFreshEntry({DateTime? date}) {
    return VoucherDraft.fresh.copyWith(
      kind: 'spend',
      date: date ?? DateTime.now(),
    );
  }

  /// Opens full-screen voucher route; pickers push on the same navigator stack.
  static Future<void> openFresh(BuildContext context) async {
    final container = ProviderScope.containerOf(context);
    container.read(voucherDraftProvider.notifier).state = draftForFreshEntry();
    await _show(context);
  }

  static Future<void> openForClient(
    BuildContext context, {
    required String clientId,
    required String projectId,
    required String kind,
    String? clientLabel,
  }) async {
    final container = ProviderScope.containerOf(context);
    container.read(voucherDraftProvider.notifier).state = VoucherDraft(
      clientId: clientId,
      projectId: projectId,
      clientLabel: clientLabel,
      kind: kind,
      date: DateTime.now(),
    );
    await _show(context);
  }

  static Future<void> openLinkedReturnFromOriginal(
    BuildContext context, {
    required AppVoucher original,
    required String projectId,
    required String returnKind,
  }) async {
    final container = ProviderScope.containerOf(context);
    final draft = await linkedReturnDraftFromOriginal(
      original: original,
      returnKind: returnKind,
      projectId: projectId,
      repo: container.read(vouchersRepositoryProvider),
    );
    container.read(voucherDraftProvider.notifier).state = draft;
    if (!context.mounted) return;
    await _show(context);
  }

  static Future<void> openProviderReturn(
    BuildContext context, {
    required AppProvider provider,
  }) async {
    final container = ProviderScope.containerOf(context);
    container.read(voucherDraftProvider.notifier).state =
        providerPrefilledSpendReturnDraft(provider: provider);
    await _show(context);
  }

  static Future<void> openEdit(BuildContext context, VoucherDraft draft) async {
    final container = ProviderScope.containerOf(context);
    final enriched = await enrichVoucherDraftRemote(
      ProviderScope.containerOf(context),
      draft,
    );
    if (!context.mounted) return;
    container.read(voucherDraftProvider.notifier).state = enriched;
    await _show(context);
  }

  static Future<void> _show(BuildContext context) async {
    final container = ProviderScope.containerOf(context);
    if (!await guardFinancialMutationFromContainer(context, container)) return;
    if (!context.mounted) return;
    await context.push(VoucherScreen.path);
  }
}
