import 'package:bnood/core/services/config/theme/app_colors.dart';
import 'package:bnood/core/ui/resources/gen/assets.gen.dart';
import 'package:bnood/core/ui/widgets/app_amount.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:flutter/material.dart';

class VoucherMovementPresentation {
  const VoucherMovementPresentation({
    required this.isReceiveMovement,
    required this.isReturn,
    required this.amountRole,
    required this.icon,
    required this.tintRole,
  });

  final bool isReceiveMovement;
  final bool isReturn;
  final AppAmountRole amountRole;
  final SvgGenImage icon;
  final VoucherMovementTintRole tintRole;

  static VoucherMovementPresentation forKind(String kind) {
    final known = AppVoucherTypes.isKnown(kind);
    final isReturn = AppVoucherTypes.isReturn(kind);
    final inbound = known
        ? AppVoucherTypes.isInboundCash(kind)
        : kind == AppVoucherTypes.receive;
    if (isReturn && kind == AppVoucherTypes.spendReturn) {
      return VoucherMovementPresentation(
        isReceiveMovement: false,
        isReturn: true,
        amountRole: AppAmountRole.receive,
        icon: Assets.icons.retrySingleArrowOutline,
        tintRole: VoucherMovementTintRole.spendReturn,
      );
    }
    if (isReturn && kind == AppVoucherTypes.clientRefund) {
      return VoucherMovementPresentation(
        isReceiveMovement: true,
        isReturn: true,
        amountRole: AppAmountRole.spend,
        icon: Assets.icons.retrySingleArrowOutline,
        tintRole: VoucherMovementTintRole.clientRefund,
      );
    }
    if (inbound) {
      return VoucherMovementPresentation(
        isReceiveMovement: true,
        isReturn: false,
        amountRole: AppAmountRole.receive,
        icon: Assets.icons.arrowDownLeftCircleOutline,
        tintRole: VoucherMovementTintRole.receive,
      );
    }
    return VoucherMovementPresentation(
      isReceiveMovement: false,
      isReturn: false,
      amountRole: AppAmountRole.spend,
      icon: Assets.icons.arrowUpRightCircleOutline,
      tintRole: VoucherMovementTintRole.spend,
    );
  }

  Color tintColor(AppColors colors) {
    switch (tintRole) {
      case VoucherMovementTintRole.receive:
        return colors.receive;
      case VoucherMovementTintRole.spend:
        return colors.spend;
      case VoucherMovementTintRole.spendReturn:
        return colors.primary;
      case VoucherMovementTintRole.clientRefund:
        return colors.warning;
    }
  }

  Color tintBackground(AppColors colors) {
    switch (tintRole) {
      case VoucherMovementTintRole.receive:
        return colors.successBg;
      case VoucherMovementTintRole.spend:
        return colors.errorBg;
      case VoucherMovementTintRole.spendReturn:
        return colors.primaryTint;
      case VoucherMovementTintRole.clientRefund:
        return colors.warningBg;
    }
  }
}

enum VoucherMovementTintRole { receive, spend, spendReturn, clientRefund }