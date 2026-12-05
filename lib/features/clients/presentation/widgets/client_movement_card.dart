import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/domain/formatting/display_digits.dart';
import '../../../../core/domain/money/remote_money_units.dart';
import '../../../../core/ui/widgets/app_amount.dart';
import '../../../../app/widgets/shell_nav_icon.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_movement_presentation.dart';

/// Subtitle semantics for [ClientMovementCard].
enum ClientMovementCardContext {
  /// Client detail, movements list, and home previews — counterparty when known.
  clientLedger,

  /// Craftsman or supplier detail history — linked client, not the page subject.
  partyDetail,
}

/// Approved transaction card body (detail grouped card and full movements list).
class ClientMovementCard extends StatelessWidget {
  const ClientMovementCard({
    super.key,
    required this.line,
    required this.localeCode,
    this.padding = const EdgeInsets.symmetric(vertical: AppSize.spaceSM),
    this.contextMode = ClientMovementCardContext.clientLedger,
    this.partyClientId,
    this.partyClientName,
    this.hideAmount = false,
  });

  final ClientDetailMovementLine line;
  final String localeCode;
  final EdgeInsetsGeometry padding;
  final ClientMovementCardContext contextMode;
  final String? partyClientId;
  final String? partyClientName;
  final bool hideAmount;

  static String formatMovementDate(DateTime date, String localeCode) {
    final locale = localeCode == 'ar' ? 'ar_EG' : 'en_US';
    final formatted = DateFormat(
      'EEE dd MMM yyyy',
      locale,
    ).format(date.toLocal());
    return DisplayDigits.toWesternDigits(formatted);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final text = context.text;
    final t = line.transaction;
    final presentation = VoucherMovementPresentation.forKind(t.kind);
    final tint = presentation.tintColor(colors);
    final tintBg = presentation.tintBackground(colors);
    final icon = presentation.icon;

    final title = switch (t.kind) {
      AppVoucherTypes.receive => l10n.clientReceiveMovementDetail,
      AppVoucherTypes.clientRefund => l10n.voucherClientRefundMovementTitle,
      AppVoucherTypes.spendReturn => line.itemName ?? l10n.voucherSpendReturnMovementTitle,
      _ => line.itemName ?? l10n.clientDetailUnspecifiedItem,
    };
    final String? subtitle;
    final String? subtitleClientId;
    if (contextMode == ClientMovementCardContext.partyDetail) {
      final clientId = partyClientId?.trim();
      if (clientId != null && clientId.isNotEmpty) {
        subtitle = partyClientName?.trim();
        subtitleClientId = clientId;
      } else {
        subtitle = null;
        subtitleClientId = null;
      }
    } else {
      subtitle = line.payeeName?.trim();
      subtitleClientId = null;
    }
    final description = t.description?.trim();
    final showDescription = description != null && description.isNotEmpty;

    final dateLabel = formatMovementDate(t.date, localeCode);
    final methodLabel = t.method == 'transfer' ? l10n.transfer : l10n.cash;

    final badges = <_BadgeSpec>[
      if (presentation.isReturn)
        _BadgeSpec(
          label: l10n.voucherReturnBadge,
          color: colors.primaryDark,
          bg: colors.primaryTint,
        ),
      if (AppVoucherTypes.usesSpendEntryFields(t.kind) && t.expenseType != null)
        _BadgeSpec(
          label: t.expenseType == 'labor' ? l10n.labor : l10n.materials,
          color: colors.onSurfaceMuted,
          bg: colors.surfaceSunken,
        ),
      _BadgeSpec(
        label: methodLabel,
        color: colors.onSurfaceMuted,
        bg: colors.surfaceSunken,
      ),
    ];

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: Directionality.of(context),
            children: [
              Material(
                color: tintBg,
                shape: AppShape.superellipse(radius: 10),
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: AppSize.statIconBox,
                  height: AppSize.statIconBox,
                  child: Center(
                    child: ShellNavIcon(
                      asset: icon,
                      color: tint,
                      size: AppSize.iconSmall,
                    ),
                  ),
                ),
              ),
              AppSize.spaceMD.gap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: text.body.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null && subtitle.isNotEmpty) ...[
                      AppSize.spaceXS.gap,
                      _MovementSubtitle(
                        label: subtitle,
                        clientId: subtitleClientId,
                        style: text.caption.copyWith(
                          color: subtitleClientId != null
                              ? colors.primaryDark
                              : colors.onSurfaceMuted,
                          fontWeight: subtitleClientId != null
                              ? FontWeight.w700
                              : null,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              AppSize.spaceSM.gap,
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!hideAmount)
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: AppAmount(
                          piastres: t.amountPiastres,
                          role: presentation.amountRole,
                          size: AppAmountSize.medium,
                          localeCode: localeCode,
                          minorPerMajor: line.usesRemoteMinorUnits
                              ? RemoteMoneyUnits.minorPerMajor
                              : 100,
                        ),
                      ),
                    AppSize.spaceXS.gap,
                    Text(
                      dateLabel,
                      style: text.caption.copyWith(
                        color: colors.onSurfaceMuted,
                      ),
                      textAlign: TextAlign.end,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (showDescription) ...[
            AppSize.spaceSM.gap,
            Text(
              description,
              style: text.caption.copyWith(color: colors.onSurfaceMuted),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          if (badges.isNotEmpty) ...[
            AppSize.spaceSM.gap,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: AppSize.spaceXS,
                runSpacing: AppSize.spaceXS,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final badge in badges)
                    _MovementBadge(
                      label: badge.label,
                      color: badge.color,
                      bg: badge.bg,
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MovementSubtitle extends StatelessWidget {
  const _MovementSubtitle({
    required this.label,
    required this.style,
    this.clientId,
  });

  final String label;
  final TextStyle style;
  final String? clientId;

  @override
  Widget build(BuildContext context) {
    final child = Text(
      label,
      style: style,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    if (clientId == null) return child;
    return AppPressable(
      onPressed: () => context.push('/clients/$clientId'),
      child: child,
    );
  }
}

class _BadgeSpec {
  const _BadgeSpec({
    required this.label,
    required this.color,
    required this.bg,
  });

  final String label;
  final Color color;
  final Color bg;
}

class _MovementBadge extends StatelessWidget {
  const _MovementBadge({
    required this.label,
    required this.color,
    required this.bg,
  });

  final String label;
  final Color color;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSize.radiusSM),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSize.spaceSM,
          vertical: 2,
        ),
        child: Text(
          label,
          style: context.text.caption.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
