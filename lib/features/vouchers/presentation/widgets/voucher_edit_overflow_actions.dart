import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/ui/resources/gen/assets.gen.dart';
import '../../../../core/ui/widgets/app_overflow_menu.dart';

/// Overflow rows for voucher **edit** only (return + delete when applicable).
List<AppOverflowMenuAction> buildVoucherEditOverflowActions({
  required AppLocalizations l10n,
  required VoucherDraft draft,
  required void Function() onDelete,
  required void Function(String returnKind) onLinkedReturn,
}) {
  if (draft.editingTransactionId == null) return const [];

  final actions = <AppOverflowMenuAction>[];

  if (draft.kind == AppVoucherTypes.spend && !draft.isReturnKind) {
    actions.add(
      AppOverflowMenuAction(
        label: l10n.voucherPartialSpendReturn,
        icon: Assets.icons.retrySingleArrowOutline,
        onSelected: () => onLinkedReturn(AppVoucherTypes.spendReturn),
      ),
    );
  }
  if (draft.kind == AppVoucherTypes.receive && !draft.isReturnKind) {
    actions.add(
      AppOverflowMenuAction(
        label: l10n.voucherPartialClientRefund,
        icon: Assets.icons.retrySingleArrowOutline,
        onSelected: () => onLinkedReturn(AppVoucherTypes.clientRefund),
      ),
    );
  }

  actions.add(
    AppOverflowMenuAction(
      label: l10n.delete,
      icon: Assets.icons.deleteSquareOutline,
      destructive: true,
      onSelected: onDelete,
    ),
  );

  return actions;
}