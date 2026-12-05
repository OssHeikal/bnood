import 'package:flutter/material.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/layout/app_layout.dart';
import '../../../../core/ui/layout/bnood_max_width.dart';
import '../../../../core/ui/layout/bnood_two_column.dart';
import 'package:bnood/features/providers/data/app_provider_record.dart';
import '../../../../core/ui/widgets/app_amount.dart';
import '../../../../core/ui/resources/gen/assets.gen.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../core/ui/widgets/skeleton/async_value_body.dart';
import '../../../../app/widgets/shell_nav_icon.dart';
import '../../../../core/account/account_office_providers.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/home/presentation/widgets/home_section_header.dart';
import 'package:bnood/features/providers/presentation/models/provider_detail_agreement_totals.dart';
import 'package:bnood/features/providers/presentation/providers/provider_detail_provider.dart';
import 'package:bnood/features/providers/presentation/models/provider_detail_snapshot.dart';
import 'package:bnood/features/providers/presentation/sheets/provider_client_assignments_sheet.dart';
import 'package:bnood/features/providers/presentation/sheets/provider_edit_sheet.dart';
import 'package:bnood/features/providers/presentation/actions/provider_mutation_actions.dart';
import 'package:bnood/features/clients/presentation/widgets/client_movement_card.dart';
import 'package:bnood/features/clients/presentation/widgets/interactive_movement_card.dart';
import 'package:bnood/features/providers/presentation/models/provider_detail_voucher_line.dart';
import 'package:bnood/features/providers/presentation/widgets/provider_detail_linked_client_block.dart';
import 'package:bnood/features/providers/presentation/widgets/provider_detail_loading_skeleton.dart';
import 'package:bnood/features/providers/presentation/widgets/provider_detail_metric_stack.dart';
import 'package:bnood/features/providers/presentation/widgets/provider_detail_totals_cards.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_launcher.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_gates.dart';

class ProviderDetailScreen extends ConsumerStatefulWidget {
  const ProviderDetailScreen({super.key, required this.providerId});

  final String providerId;

  @override
  ConsumerState<ProviderDetailScreen> createState() =>
      _ProviderDetailScreenState();
}

class _ProviderDetailScreenState extends ConsumerState<ProviderDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(providerDetailProvider(widget.providerId).notifier)
          .refetchOnOpen();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final detail = ref.watch(providerDetailProvider(widget.providerId));
    final provider = detail.valueOrNull?.provider;
    final phone = provider?.phone?.trim();
    final hasPhone = phone != null && phone.isNotEmpty;
    final canManage =
        ref.watch(accountOfficeCanManageProvider(OfficePermissionArea.providers));
    final showMoney = ref.watch(accountOfficeClientMoneyVisibleProvider);
    final voucherMutations =
        ref.watch(accountOfficeVoucherMutationsEnabledProvider);

    return HomeFoundationScope(
      child: Builder(
        builder: (context) {
          final colors = context.colors;
          return Scaffold(
            backgroundColor: colors.canvas,
            appBar: CustomAppBar(
              title: provider?.name ?? l10n.directoryTitle,
              subtitle: hasPhone ? phone : null,
              subtitleLtr: true,
              actions: [
                if (provider != null && canManage) ...[
                  CustomAppBarAction(
                    key: const Key('provider_detail_edit'),
                    tooltip: l10n.edit,
                    onPressed: () async {
                      await showProviderEditSheet(context, provider: provider);
                      if (!context.mounted) return;
                      await ref
                          .read(
                            providerDetailProvider(widget.providerId).notifier,
                          )
                          .refreshSilently();
                    },
                    child: ShellNavIcon(
                      asset: Assets.icons.documentEditOutline,
                      color: colors.onSurface,
                      size: AppSize.icon,
                      semanticsLabel: l10n.edit,
                    ),
                  ),
                  CustomAppBarAction(
                    key: const Key('provider_detail_delete'),
                    tooltip: l10n.delete,
                    onPressed: () async {
                      final deleted = await confirmDeleteProvider(
                        context,
                        ref,
                        providerId: provider.id,
                        name: provider.name,
                      );
                      if (deleted && context.mounted) {
                        Navigator.of(context).maybePop();
                      }
                    },
                    child: ShellNavIcon(
                      asset: Assets.icons.deleteSquareOutline,
                      color: colors.onSurface,
                      size: AppSize.icon,
                      semanticsLabel: l10n.delete,
                    ),
                  ),
                ],
              ],
            ),
            body: RefreshIndicator.adaptive(
              onRefresh: () => ref
                  .read(providerDetailProvider(widget.providerId).notifier)
                  .refetchOnOpen(),
              child: BnoodMaxWidth(
                maxWidth: AppLayout.pageMaxWidth,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    0,
                    AppSize.spaceSM,
                    0,
                    AppSize.spaceMD + MediaQuery.paddingOf(context).bottom,
                  ),
                  children: [
                    AsyncValueBody(
                      value: detail,
                      loadingPlaceholder: ProviderDetailLoadingSkeleton(
                        showClients: detail.valueOrNull != null,
                      ),
                      error: (error, _) {
                        if (error is ProviderDetailNotFound) {
                          return AppCard(
                            child: AppFallback.section(
                              icon: Icons.person_off_outlined,
                              title: l10n.providerDetailNotFoundTitle,
                            ),
                          );
                        }
                        return AppCard(
                          child: AppFallback.section(
                            icon: Icons.error_outline,
                            title: l10n.providersLoadErrorTitle,
                            description: screenErrorDescription(l10n, error),
                            actions: [
                              AppFallbackAction(
                                label: l10n.retry,
                                onPressed: () => ref
                                    .read(
                                      providerDetailProvider(
                                        widget.providerId,
                                      ).notifier,
                                    )
                                    .refetchOnOpen(),
                                role: AppFallbackActionRole.tertiary,
                              ),
                            ],
                          ),
                        );
                      },
                      data: (data) => _ProviderDetailBody(
                        providerId: widget.providerId,
                        data: data,
                        localeCode: localeCode,
                        canManageProviders: canManage,
                        showMoney: showMoney,
                        voucherMutationsEnabled: voucherMutations,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProviderDetailBody extends ConsumerWidget {
  const _ProviderDetailBody({
    required this.providerId,
    required this.data,
    required this.localeCode,
    required this.canManageProviders,
    required this.showMoney,
    required this.voucherMutationsEnabled,
  });

  final String providerId;
  final ProviderDetailSnapshot data;
  final String localeCode;
  final bool canManageProviders;
  final bool showMoney;
  final bool voucherMutationsEnabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = data.provider;
    final isCraftsman = provider.type == AppProviderType.craftsman;
    Future<void> openLinkClients() async {
      await showProviderClientAssignmentsSheet(
        context: context,
        providerId: provider.id,
        providerName: provider.name,
        providerType: provider.type,
      );
      if (context.mounted) {
        await ref
            .read(providerDetailProvider(providerId).notifier)
            .refreshSilently();
      }
    }

    Future<void> afterAgreementChanged() async {
      await ref
          .read(providerDetailProvider(providerId).notifier)
          .refreshSilently();
    }

    final agreementTotals = data.clientAgreements.isNotEmpty
        ? aggregateProviderAgreements(data.clientAgreements)
        : null;
    final summary = <Widget>[
      if (showMoney && agreementTotals != null) ...[
        ProviderDetailTotalsCards(
          key: const Key('provider_detail_agreement_totals_header'),
          totals: agreementTotals,
          agreedLabel: isCraftsman
              ? l10n.craftsmanAgreedAmount
              : l10n.materials,
          paidLabel: l10n.paid,
          remainingLabel: l10n.remaining,
          localeCode: localeCode,
        ),
        AppSize.spaceXL.gap,
      ] else if (showMoney && !isCraftsman) ...[
        AppCard(
          key: const Key('provider_detail_supplier_paid_header'),
          padding: const EdgeInsets.all(AppSize.spaceMD),
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: ProviderDetailMetricStack(
              label: l10n.supplierTotalPaidLabel,
              piastres: data.totalVoucherMinor,
              role: AppAmountRole.spend,
              localeCode: localeCode,
            ),
          ),
        ),
        AppSize.spaceXL.gap,
      ],
      ...[
        HomeSectionHeader(
          title: l10n.providerDetailLinkedClientsTitle,
          actionLabel: canManageProviders ? l10n.linkClients : null,
          onAction: canManageProviders ? openLinkClients : null,
          actionEnabled: canManageProviders,
          actionKey: const Key('provider_detail_link_clients'),
        ),
        AppSize.spaceSM.gap,
        if (data.clientAgreements.isEmpty)
          AppCard(
            child: AppFallback.section(
              icon: Icons.people_outline,
              title: l10n.providerDetailNoLinkedClients,
              actions: [
                if (canManageProviders)
                  AppFallbackAction(
                    label: l10n.linkClients,
                    onPressed: openLinkClients,
                    role: AppFallbackActionRole.tertiary,
                  ),
              ],
            ),
          )
        else
          for (var i = 0; i < data.clientAgreements.length; i++) ...[
            if (i > 0) AppSize.spaceMD.gap,
            ProviderDetailLinkedClientBlock(
              row: data.clientAgreements[i],
              providerId: providerId,
              providerName: provider.name,
              providerType: provider.type,
              localeCode: localeCode,
              onChanged: afterAgreementChanged,
              canManage: canManageProviders,
              hideMoney: !showMoney,
            ),
          ],
        AppSize.spaceXL.gap,
      ],
    ];
    Future<void> openReturnVoucher() async {
      if (!voucherMutationsEnabled) return;
      if (!await guardFinancialMutation(context, ref)) return;
      if (!context.mounted) return;
      await VoucherLauncher.openProviderReturn(context, provider: provider);
      if (context.mounted) {
        await ref
            .read(providerDetailProvider(providerId).notifier)
            .refreshSilently();
      }
    }

    final ledger = <Widget>[
      if (voucherMutationsEnabled) ...[
        AppButton.secondary(
          key: const Key('provider_detail_record_return'),
          text: l10n.voucherRegisterReturn,
          onPressed: openReturnVoucher,
        ),
        AppSize.spaceMD.gap,
      ],
      if (data.voucherHistory.isNotEmpty) ...[
        HomeSectionHeader(title: l10n.movements),
        if (isCraftsman) AppSize.spaceSM.gap,
        if (!isCraftsman) AppSize.spaceSM.gap,
        for (var i = 0; i < data.voucherHistory.length; i++) ...[
          if (i > 0) AppSize.spaceMD.gap,
          InteractiveMovementCard(
            key: Key(
              'provider_detail_movement_${data.voucherHistory[i].voucher.id}',
            ),
            line: providerVoucherMovementLine(data.voucherHistory[i]),
            localeCode: localeCode,
            mutationsEnabled: voucherMutationsEnabled,
            hideAmount: !showMoney,
            contextMode: ClientMovementCardContext.partyDetail,
            partyClientId: data.voucherHistory[i].voucher.clientId,
            partyClientName: data.voucherHistory[i].clientName,
            ledgerClientId: data.voucherHistory[i].voucher.clientId,
          ),
        ],
      ],
    ];
    if (context.isMobileLayout) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [...summary, ...ledger],
      );
    }
    final lead = ledger.isEmpty
        ? 0.0
        : HomeSectionHeader.columnLeadBeforeContent(context);
    return BnoodTwoColumn(
      spacing: AppSize.spaceLG,
      crossAxisAlignment: CrossAxisAlignment.start,
      start: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (lead > 0) SizedBox(height: lead),
          ...summary,
        ],
      ),
      end: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: ledger.isEmpty ? [const SizedBox.shrink()] : ledger,
      ),
    );
  }
}
