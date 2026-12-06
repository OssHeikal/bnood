import 'package:flutter/material.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/layout/app_form_route_canvas.dart';
import '../../../../core/ui/widgets/sheet_keyboard_back_scope.dart';
import '../../../../core/ui/widgets/app_decision.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_launcher.dart';
import 'package:bnood/features/vouchers/presentation/sheets/voucher_sheet.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_edit_overflow_actions.dart';
import '../../../../core/ui/widgets/app_overflow_menu.dart';

class VoucherScreen extends ConsumerWidget {
  const VoucherScreen({super.key});

  static const path = '/voucher';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(voucherDraftProvider);
    final l10n = AppLocalizations.of(context);
    final isEditing = draft.editingTransactionId != null;
    final title = isEditing
        ? l10n.edit
        : switch (draft.kind) {
            AppVoucherTypes.spendReturn => l10n.voucherSpendReturnTitle,
            AppVoucherTypes.clientRefund => l10n.voucherClientRefundTitle,
            AppVoucherTypes.spend => l10n.voucherSpendTitle,
            _ => l10n.voucherReceiveTitle,
          };

    return AppFormRouteCanvas(
      child: HomeFoundationScope(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            if (SheetKeyboardBackScope.shouldDeferPopForKeyboard(context)) {
              FocusManager.instance.primaryFocus?.unfocus();
              return;
            }
            await _handleBack(context, ref);
          },
          child: Scaffold(
            appBar: CustomAppBar(
              title: title,
              leading: BackButton(onPressed: () => _handleBack(context, ref)),
              actions: isEditing
                  ? [
                      Builder(
                        builder: (context) {
                          final overflow = buildVoucherEditOverflowActions(
                            l10n: l10n,
                            draft: draft,
                            onDelete: () =>
                                voucherSheetStateKey.currentState?.requestDelete(),
                            onLinkedReturn: (returnKind) =>
                                voucherSheetStateKey.currentState
                                    ?.requestLinkedReturn(returnKind),
                          );
                          if (overflow.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return AppOverflowMenu(
                            buttonKey: const Key('voucher_edit_overflow'),
                            actions: overflow,
                          );
                        },
                      ),
                    ]
                  : null,
            ),
            body: VoucherSheet(
              key: voucherSheetStateKey,
              presentation: VoucherSheetPresentation.fullScreen,
            ),
          ),
        ),
      ),
    );
  }

  static Future<void> _handleBack(BuildContext context, WidgetRef ref) async {
    final sheet = voucherSheetStateKey.currentState;
    if (sheet != null && sheet.hasNestedRouteToPop) {
      Navigator.of(context).pop();
      return;
    }
    final dirty = sheet?.hasUnsavedChanges() ?? false;
    if (dirty) {
      final l10n = AppLocalizations.of(context);
      final answer = await AppDecision.show(
        context,
        title: l10n.voucherDiscardTitle,
        description: l10n.voucherDiscardDescription,
        confirmLabel: l10n.discard,
        cancelLabel: l10n.cancel,
        tone: AppTone.danger,
      );
      if (answer != OverlayAnswer.confirmed || !context.mounted) return;
    }
    if (context.mounted) context.pop();
  }
}

bool voucherDraftsEqual(VoucherDraft a, VoucherDraft b) {
  return a.clientId == b.clientId &&
      a.projectId == b.projectId &&
      a.clientLabel == b.clientLabel &&
      a.kind == b.kind &&
      a.expenseType == b.expenseType &&
      a.method == b.method &&
      a.amountPiastres == b.amountPiastres &&
      a.itemId == b.itemId &&
      a.supplierId == b.supplierId &&
      a.craftsmanId == b.craftsmanId &&
      a.description == b.description &&
      a.editingTransactionId == b.editingTransactionId &&
      a.receiptImagePath == b.receiptImagePath &&
      a.providerLinkedToClient == b.providerLinkedToClient &&
      a.originalVoucherId == b.originalVoucherId &&
      a.maxReturnAmountMinor == b.maxReturnAmountMinor &&
      a.originalVoucherAmountMinor == b.originalVoucherAmountMinor;
}
