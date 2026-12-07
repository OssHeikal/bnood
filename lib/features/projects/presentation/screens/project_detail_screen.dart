import 'package:flutter/material.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/domain/money/remote_money_units.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/layout/app_layout.dart';
import '../../../../core/ui/layout/bnood_max_width.dart';
import '../../../../core/ui/layout/bnood_two_column.dart';
import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/domain/formatting/see_all_label.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../core/ui/resources/gen/assets.gen.dart';
import '../../../../core/ui/widgets/app_overflow_menu.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import 'package:bnood/features/clients/presentation/sheets/client_edit_sheet.dart';
import 'package:bnood/features/projects/domain/project_detail_params.dart';
import 'package:bnood/features/projects/presentation/providers/project_detail_provider.dart';
import '../../../../core/ui/widgets/skeleton/async_value_body.dart';
import '../../../../core/account/account_office_providers.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/home/presentation/widgets/home_section_header.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_launcher.dart';
import 'package:bnood/features/clients/presentation/actions/client_movements_navigation.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/clients/presentation/sheets/craftsman_assignments_sheet.dart';
import 'package:bnood/features/clients/presentation/sheets/engineer_edit_sheet.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_action_grid.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_engineer_card.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_item_row.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_loading_skeleton.dart';
import 'package:bnood/features/clients/presentation/widgets/client_detail_stat_grid.dart';
import 'package:bnood/features/projects/presentation/actions/project_mutation_actions.dart';
import '../../../../core/ui/widgets/app_detail_tab_footer.dart';
import 'package:bnood/features/projects/presentation/widgets/project_detail_movements_tab.dart';
import 'package:bnood/features/projects/presentation/widgets/project_detail_photos_tab.dart';
import 'package:bnood/features/projects/presentation/widgets/project_detail_providers_tab.dart';
import 'package:bnood/features/projects/presentation/sheets/project_photo_upload_sheet.dart';
import 'package:bnood/features/projects/presentation/providers/project_photos_provider.dart';
import 'package:bnood/features/subscription/data/subscription_riverpod.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_limit_handler.dart';
import 'project_detail_phone_layout.dart';

class ProjectDetailScreen extends ConsumerWidget {
  const ProjectDetailScreen({super.key, required this.clientId, required this.projectId});

  final String clientId;
  final String projectId;

  ProjectDetailParams get _params => (clientId: clientId, projectId: projectId);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final detail = ref.watch(projectDetailProvider(_params));
    final snapshot = detail.valueOrNull;

    return HomeFoundationScope(
      child: Builder(
        builder: (context) {
          final colors = context.colors;
          final client = snapshot?.client;
          final project = snapshot?.project;
          final isArchived = client?.archivedAt != null;
          final canManageProject = snapshot != null &&
              !isArchived &&
              ref.watch(
                accountOfficeCanManageProvider(OfficePermissionArea.projects),
              );
          final bottomPad = AppSize.spaceMD + MediaQuery.paddingOf(context).bottom;

          Widget archivedBanner() {
            if (!isArchived) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSize.spaceMD),
              child: _ArchivedBadge(label: l10n.clientArchivedBadge),
            );
          }

          return Scaffold(
            backgroundColor: colors.canvas,
            appBar: CustomAppBar(
              title: project?.name ?? l10n.navProjects,
              subtitle: client?.name,
              actions: [
                if (canManageProject && client != null && project != null)
                  AppOverflowMenu(
                    buttonKey: const Key('project_detail_overflow'),
                    actions: [
                      AppOverflowMenuAction(
                        label: l10n.edit,
                        icon: Assets.icons.documentEditOutline,
                        onSelected: () => showClientEditSheet(
                          context: context,
                          clientId: clientId,
                          clientName: client.name,
                          phone: client.phone,
                        ),
                      ),
                      AppOverflowMenuAction(
                        label: l10n.delete,
                        icon: Assets.icons.deleteSquareOutline,
                        destructive: true,
                        onSelected: () => confirmDeleteProject(
                          context: context,
                          ref: ref,
                          projectId: project.id,
                          clientId: clientId,
                          projectName: project.name,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            body: AsyncValueBody(
              value: detail,
              loadingPlaceholder: _paddedScrollBody(
                context,
                bottomPad,
                children: [
                  archivedBanner(),
                  const ClientDetailStatSkeleton(),
                  AppSize.spaceLG.gap,
                  const ClientDetailLoadingSkeleton(),
                ],
              ),
              error: (e, _) => _paddedScrollBody(
                context,
                bottomPad,
                children: [
                  archivedBanner(),
                  AppCard(
                    child: AppFallback.section(
                      icon: Icons.error_outline,
                      title: l10n.clientDetailLoadErrorTitle,
                      description: screenErrorDescription(l10n, e),
                      actions: [
                        AppFallbackAction(
                          label: l10n.retry,
                          onPressed: () => ref.read(projectDetailProvider(_params).notifier).refreshSilently(),
                          role: AppFallbackActionRole.tertiary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              data: (data) {
                final body = _ProjectDetailBody(
                  clientId: clientId,
                  projectId: projectId,
                  detailParams: _params,
                  data: data,
                  localeCode: localeCode,
                );
                if (context.isMobileLayout) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (isArchived)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            context.pageGutter,
                            AppSize.spaceSM,
                            context.pageGutter,
                            AppSize.spaceMD,
                          ),
                          child: _ArchivedBadge(label: l10n.clientArchivedBadge),
                        )
                      else
                        SizedBox(height: AppSize.spaceSM),
                      Expanded(child: body),
                    ],
                  );
                }
                return BnoodMaxWidth(
                  maxWidth: AppLayout.pageMaxWidth,
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(0, AppSize.spaceSM, 0, bottomPad),
                    children: [archivedBanner(), body],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

Widget _paddedScrollBody(BuildContext context, double bottomPad, {required List<Widget> children}) {
  if (context.isMobileLayout) {
    final gutter = context.pageGutter;
    return ListView(padding: EdgeInsets.fromLTRB(gutter, AppSize.spaceSM, gutter, bottomPad), children: children);
  }
  return BnoodMaxWidth(
    maxWidth: AppLayout.pageMaxWidth,
    child: ListView(padding: EdgeInsets.fromLTRB(0, AppSize.spaceSM, 0, bottomPad), children: children),
  );
}

class _ProjectDetailBody extends ConsumerWidget {
  const _ProjectDetailBody({
    required this.clientId,
    required this.projectId,
    required this.detailParams,
    required this.data,
    required this.localeCode,
  });

  final String clientId;
  final String projectId;
  final ProjectDetailParams detailParams;
  final ClientDetailSnapshot data;
  final String localeCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isArchived = data.client.archivedAt != null;
    final perms = ref.watch(officeAccountPermissionsProvider);
    final showMoney = perms.canViewClientMoney;
    final canCreateVoucher = perms.canCreateVoucher && !isArchived;
    final voucherMutations =
        (perms.canEditVoucher || perms.canDeleteVoucher) && !isArchived;
    final canManageProject =
        perms.canManage(OfficePermissionArea.projects) && !isArchived;
    final mutationsEnabled = canManageProject;
    final canViewPhotos = perms.canViewPhotos;
    final canManagePhotos = perms.canManagePhotos && !isArchived;

    Future<void> openPhotosUpload() async {
      if (!canManagePhotos) return;
      final entitlements =
          ref.read(subscriptionProvider).valueOrNull?.entitlements;
      final allowed = await SubscriptionLimitHandler.gate(
        context: context,
        ref: ref,
        kind: SubscriptionLimitKind.photoLibrary,
        allowed: entitlements?.canAddProjectPhoto ?? true,
        cap: entitlements?.photoLibraryCap,
      );
      if (!allowed || !context.mounted) return;
      final uploaded = await showProjectPhotoUploadSheet(
        context: context,
        projectId: projectId,
      );
      if (uploaded == true && context.mounted) {
        ref.invalidate(projectPhotosProvider);
        ref.invalidate(subscriptionProvider);
      }
    }

    Future<void> openAssignments() async {
      if (!mutationsEnabled) return;
      await showCraftsmanAssignmentsSheet(context: context, projectId: data.project.id, clientId: clientId);
      if (context.mounted) {
        ref.read(projectDetailProvider(detailParams).notifier).refreshSilently();
      }
    }

    Future<void> openSupplierAssignments() async {
      if (!mutationsEnabled) return;
      await showSupplierAssignmentsSheet(context: context, projectId: data.project.id, clientId: clientId);
      if (context.mounted) {
        ref.read(projectDetailProvider(detailParams).notifier).refreshSilently();
      }
    }

    void openVoucher(String kind) {
      if (!canCreateVoucher) return;
      VoucherLauncher.openForClient(
        context,
        clientId: clientId,
        projectId: data.project.id,
        clientLabel: data.client.name,
        kind: kind,
      ).then((_) {
        if (context.mounted) {
          ref.read(projectDetailProvider(detailParams).notifier).refreshSilently();
        }
      });
    }

    final minorPerMajor = data.usesRemoteMoney ? RemoteMoneyUnits.minorPerMajor : 100;

    final scrollHeader = <Widget>[
      ClientDetailStatGrid(
        receivedPiastres: data.receivedPiastres,
        spentPiastres: data.spentPiastres,
        remainingPiastres: data.remainingPiastres,
        localeCode: localeCode,
        minorPerMajor: minorPerMajor,
        hideMoney: !showMoney,
      ),
      AppSize.spaceLG.gap,
      ClientDetailActionGrid(
        isArchived: isArchived,
        mutationsEnabled: canCreateVoucher && !data.onlineIdentityOnly,
        statementEnabled: showMoney && !data.onlineIdentityOnly,
        onlineIdentityOnly: data.onlineIdentityOnly,
        onReceive: data.onlineIdentityOnly ? () {} : () => openVoucher('receive'),
        onSpend: data.onlineIdentityOnly ? () {} : () => openVoucher('spend'),
        onStatement: () {
          if (!showMoney || data.onlineIdentityOnly) return;
          context.push('/clients/$clientId/statement');
        },
        onArchive: () => confirmArchiveProject(
          context: context,
          ref: ref,
          projectId: data.project.id,
          clientId: clientId,
          projectName: data.project.name,
        ),
      ),
      if (!data.onlineIdentityOnly) ...[
        AppSize.spaceXL.gap,
        ClientDetailEngineerCard(
          engineerBasisPoints: data.project.engineerBasisPoints,
          estimatedProfitPiastres: data.estimatedProfitPiastres,
          localeCode: localeCode,
          minorPerMajor: minorPerMajor,
          mutationsEnabled: mutationsEnabled,
          onEdit: () {
            if (!mutationsEnabled) return;
            showEngineerFeeSheet(
              context: context,
              clientId: clientId,
              projectId: data.project.id,
              clientName: data.client.name,
              engineerBasisPoints: data.project.engineerBasisPoints,
            );
          },
        ),
      ],
    ];

    final providersPhoneTab = ProjectDetailProvidersTab(
      clientId: clientId,
      data: data,
      localeCode: localeCode,
      mutationsEnabled: mutationsEnabled,
      onAssignCraftsmen: openAssignments,
      onAssignSuppliers: openSupplierAssignments,
    );

    final itemsTab = _ProjectDetailItemsSection(
      clientId: clientId,
      data: data,
      localeCode: localeCode,
      minorPerMajor: minorPerMajor,
      mutationsEnabled: mutationsEnabled,
      l10n: l10n,
    );

    final movementsSection = _ProjectDetailMovementsSection(
      clientId: clientId,
      data: data,
      localeCode: localeCode,
      mutationsEnabled: voucherMutations,
      hideAmount: !showMoney,
      l10n: l10n,
    );
    final onlineLedgerFallback = data.onlineIdentityOnly
        ? AppCard(
            child: AppFallback.section(
              icon: Icons.cloud_off_outlined,
              title: l10n.clientLedgerNotOnlineTitle,
              description: l10n.clientLedgerNotOnlineDescription,
            ),
          )
        : null;

    if (context.isMobileLayout) {
      final phoneHeader = [...scrollHeader, AppSize.spaceLG.gap];
      return ProjectDetailPhoneLayout(
        headerChildren: phoneHeader,
        tabLabels: [
          l10n.navItems,
          l10n.projectDetailTabProviders,
          l10n.movements,
          l10n.projectDetailTabPhotos,
        ],
        itemsTab: itemsTab.buildPhoneTab(context),
        providersTab: providersPhoneTab,
        movementsTab: onlineLedgerFallback ?? movementsSection.buildPhoneTab(context),
        photosTab: ProjectDetailPhotosTab(
          projectId: projectId,
          canView: canViewPhotos,
          canManage: canManagePhotos,
          onUpload: openPhotosUpload,
          showInlineUpload: false,
        ),
        newVoucherLabel: l10n.projectDetailNewVoucher,
        uploadPhotosLabel: l10n.projectDetailUploadPhotos,
        newVoucherEnabled: canCreateVoucher && !data.onlineIdentityOnly,
        photosUploadEnabled: canManagePhotos && canViewPhotos,
        onPhotosUpload: openPhotosUpload,
        onNewVoucher: () => openVoucher('spend'),
      );
    }

    final providersTablet = ProjectDetailProvidersTab(
      clientId: clientId,
      data: data,
      localeCode: localeCode,
      mutationsEnabled: mutationsEnabled,
      onAssignCraftsmen: openAssignments,
      onAssignSuppliers: openSupplierAssignments,
    );

    final summary = <Widget>[
      ...scrollHeader,
      AppSize.spaceXL.gap,
      providersTablet,
      AppSize.spaceXL.gap,
      HomeSectionHeader(title: l10n.projectDetailTabPhotos),
      AppSize.spaceSM.gap,
      ProjectDetailPhotosTab(
        projectId: projectId,
        canView: canViewPhotos,
        canManage: canManagePhotos,
        onUpload: openPhotosUpload,
        showInlineUpload: true,
      ),
    ];

    final ledger = <Widget>[
      if (data.onlineIdentityOnly)
        AppCard(
          child: AppFallback.section(
            icon: Icons.cloud_off_outlined,
            title: l10n.clientLedgerNotOnlineTitle,
            description: l10n.clientLedgerNotOnlineDescription,
          ),
        )
      else ...[
        ...itemsTab.tabletLedgerSection(context),
        AppSize.spaceXL.gap,
        ...movementsSection.tabletLedgerSection(context),
      ],
    ];

    return _clientDetailColumns(context, summary: summary, ledger: ledger);
  }
}

class _ProjectDetailItemsSection {
  const _ProjectDetailItemsSection({
    required this.clientId,
    required this.data,
    required this.localeCode,
    required this.minorPerMajor,
    required this.mutationsEnabled,
    required this.l10n,
  });

  final String clientId;
  final ClientDetailSnapshot data;
  final String localeCode;
  final int minorPerMajor;
  final bool mutationsEnabled;
  final AppLocalizations l10n;

  List<Widget> tabletLedgerSection(BuildContext context) {
    return [
      HomeSectionHeader(
        title: l10n.navItems,
        seeAllLabel: seeAllLabelWithCount(l10n, data.itemsCount ?? data.topItems.length),
        seeAllEnabled: mutationsEnabled,
        onSeeAll: () => context.push('/clients/$clientId/items'),
      ),
      AppSize.spaceSM.gap,
      ..._itemRows(context),
    ];
  }

  Widget buildPhoneTab(BuildContext context) {
    final seeAll = seeAllLabelWithCount(l10n, data.itemsCount ?? data.topItems.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ..._itemRows(context),
        AppSize.spaceXL.gap,
        AppDetailTabFooter(
          seeAllLabel: seeAll,
          onSeeAll: () => context.push('/clients/$clientId/items'),
          seeAllEnabled: mutationsEnabled,
          seeAllKey: const Key('project_detail_tab_see_all_items'),
        ),
      ],
    );
  }

  List<Widget> _itemRows(BuildContext context) {
    if (data.topItems.isEmpty) {
      return [
        AppCard(
          child: AppFallback.section(icon: Icons.inventory_2_outlined, title: l10n.clientDetailNoItemSpend),
        ),
      ];
    }
    return [
      for (var i = 0; i < data.topItems.length; i++) ...[
        if (i > 0) AppSize.spaceMD.gap,
        ClientDetailItemRow(
          itemName: data.topItems[i].name,
          colorKey: data.topItems[i].colorKey,
          iconName: data.topItems[i].iconName,
          breakdown: data.topItems[i].breakdown,
          localeCode: localeCode,
          minorPerMajor: minorPerMajor,
          onTap: data.topItems[i].itemId == null
              ? null
              : () => pushClientMovements(context, clientId: clientId, itemId: data.topItems[i].itemId),
        ),
      ],
    ];
  }
}

class _ProjectDetailMovementsSection {
  const _ProjectDetailMovementsSection({
    required this.clientId,
    required this.data,
    required this.localeCode,
    required this.mutationsEnabled,
    required this.hideAmount,
    required this.l10n,
  });

  final String clientId;
  final ClientDetailSnapshot data;
  final String localeCode;
  final bool mutationsEnabled;
  final bool hideAmount;
  final AppLocalizations l10n;

  List<Widget> tabletLedgerSection(BuildContext context) {
    return [
      HomeSectionHeader(
        title: l10n.movements,
        seeAllLabel: seeAllLabelWithCount(l10n, data.movementsCount ?? data.latestMovements.length),
        seeAllEnabled: true,
        onSeeAll: () => context.push('/clients/$clientId/movements'),
      ),
      AppSize.spaceSM.gap,
      ProjectDetailMovementsTab(
        clientId: clientId,
        localeCode: localeCode,
        mutationsEnabled: mutationsEnabled,
        hideAmount: hideAmount,
        movementsCount: data.movementsCount ?? data.latestMovements.length,
        lines: data.latestMovements,
        includeFooter: false,
      ),
    ];
  }

  Widget buildPhoneTab(BuildContext context) {
    return ProjectDetailMovementsTab(
      clientId: clientId,
      localeCode: localeCode,
      mutationsEnabled: mutationsEnabled,
      hideAmount: hideAmount,
      movementsCount: data.movementsCount ?? data.latestMovements.length,
      lines: data.latestMovements,
    );
  }
}

Widget _clientDetailColumns(BuildContext context, {required List<Widget> summary, required List<Widget> ledger}) {
  final lead = HomeSectionHeader.columnLeadBeforeContent(context);
  return BnoodTwoColumn(
    spacing: AppSize.spaceLG,
    crossAxisAlignment: CrossAxisAlignment.start,
    start: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: lead),
        ...summary,
      ],
    ),
    end: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: ledger),
  );
}

class _ArchivedBadge extends StatelessWidget {
  const _ArchivedBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceSunken,
          borderRadius: BorderRadius.circular(AppSize.radiusSM),
          border: Border.all(color: colors.outlineSubtle),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceMD, vertical: AppSize.spaceXS),
          child: Text(
            label,
            style: context.text.caption.copyWith(color: colors.onSurfaceMuted, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
