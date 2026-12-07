import 'package:flutter/material.dart';

import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/layout/app_layout.dart';

/// Phone-only project detail: scroll-away summary header + pinned [TabBar].
class ProjectDetailPhoneLayout extends StatefulWidget {
  const ProjectDetailPhoneLayout({
    super.key,
    required this.headerChildren,
    required this.tabLabels,
    required this.itemsTab,
    required this.providersTab,
    required this.movementsTab,
    required this.photosTab,
    required this.newVoucherLabel,
    required this.uploadPhotosLabel,
    required this.onNewVoucher,
    required this.newVoucherEnabled,
    required this.onPhotosUpload,
    required this.photosUploadEnabled,
  });

  final List<Widget> headerChildren;
  final List<String> tabLabels;
  final Widget itemsTab;
  final Widget providersTab;
  final Widget movementsTab;
  final Widget photosTab;
  final String newVoucherLabel;
  final String uploadPhotosLabel;
  final VoidCallback onNewVoucher;
  final bool newVoucherEnabled;
  final VoidCallback onPhotosUpload;
  final bool photosUploadEnabled;

  static const tabBarHeight = AppSize.fieldHeight;

  static const photosTabIndex = 3;

  /// Bottom inset so tab lists clear the contextual [FloatingActionButton.extended].
  static double fabScrollClearance(BuildContext context) {
    const extendedFabHeight = 48.0;
    return extendedFabHeight +
        AppSize.spaceLG +
        AppSize.spaceMD +
        MediaQuery.paddingOf(context).bottom;
  }

  @override
  State<ProjectDetailPhoneLayout> createState() =>
      _ProjectDetailPhoneLayoutState();
}

class _ProjectDetailPhoneLayoutState extends State<ProjectDetailPhoneLayout>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(widget.tabLabels.length == 4, 'Expected 4 tab labels');
    final colors = context.colors;
    final textTheme = context.text;
    final gutter = context.pageGutter;
    const dividerHeight = 1.0;
    final barBodyHeight = ProjectDetailPhoneLayout.tabBarHeight - dividerHeight;
    final fabClearance = ProjectDetailPhoneLayout.fabScrollClearance(context);
    final onPhotosTab =
        _tabController.index == ProjectDetailPhoneLayout.photosTabIndex;
    final bottomSafe = MediaQuery.paddingOf(context).bottom;

    return Stack(
      fit: StackFit.expand,
      children: [
        NestedScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(gutter, 0, gutter, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: widget.headerChildren,
                  ),
                ),
              ),
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
                sliver: SliverPersistentHeader(
                  pinned: true,
                  delegate: _PinnedTabBarHeader(
                    height: ProjectDetailPhoneLayout.tabBarHeight,
                    child: ColoredBox(
                      color: colors.canvas,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: barBodyHeight,
                            child: TabBar(
                              controller: _tabController,
                              isScrollable: false,
                              tabAlignment: TabAlignment.fill,
                              dividerHeight: 0,
                              indicatorSize: TabBarIndicatorSize.label,
                              indicatorWeight: 3,
                              splashFactory: NoSplash.splashFactory,
                              overlayColor: WidgetStateProperty.all(
                                colors.primary.withValues(alpha: 0.08),
                              ),
                              indicatorColor: colors.primary,
                              labelColor: colors.primaryDark,
                              unselectedLabelColor: colors.onSurfaceMuted,
                              labelPadding: const EdgeInsets.symmetric(
                                horizontal: AppSize.spaceXS,
                              ),
                              labelStyle: textTheme.caption.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                              unselectedLabelStyle: textTheme.caption.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                              tabs: [
                                for (final label in widget.tabLabels)
                                  Tab(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(label),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Divider(
                            height: dividerHeight,
                            thickness: dividerHeight,
                            color: colors.outlineSubtle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            controller: _tabController,
            children: [
              _ProjectDetailTabScroll(
                storageKey: 'project_detail_tab_items',
                horizontalGutter: gutter,
                extraBottomPadding: fabClearance,
                child: widget.itemsTab,
              ),
              _ProjectDetailTabScroll(
                storageKey: 'project_detail_tab_providers',
                horizontalGutter: gutter,
                extraBottomPadding: fabClearance,
                child: widget.providersTab,
              ),
              _ProjectDetailTabScroll(
                storageKey: 'project_detail_tab_movements',
                horizontalGutter: gutter,
                extraBottomPadding: fabClearance,
                child: widget.movementsTab,
              ),
              _ProjectDetailTabScroll(
                storageKey: 'project_detail_tab_photos',
                horizontalGutter: gutter,
                extraBottomPadding: fabClearance,
                child: widget.photosTab,
              ),
            ],
          ),
        ),
        PositionedDirectional(
          start: gutter,
          bottom: AppSize.spaceMD + bottomSafe,
          child: _ProjectDetailContextFab(
            onPhotosTab: onPhotosTab,
            newVoucherLabel: widget.newVoucherLabel,
            uploadPhotosLabel: widget.uploadPhotosLabel,
            newVoucherEnabled: widget.newVoucherEnabled,
            onNewVoucher: widget.onNewVoucher,
            onPhotosUpload: widget.onPhotosUpload,
            photosUploadEnabled: widget.photosUploadEnabled,
            colors: colors,
            textTheme: textTheme,
          ),
        ),
      ],
    );
  }
}

class _ProjectDetailContextFab extends StatelessWidget {
  const _ProjectDetailContextFab({
    required this.onPhotosTab,
    required this.newVoucherLabel,
    required this.uploadPhotosLabel,
    required this.newVoucherEnabled,
    required this.onNewVoucher,
    required this.onPhotosUpload,
    required this.photosUploadEnabled,
    required this.colors,
    required this.textTheme,
  });

  final bool onPhotosTab;
  final String newVoucherLabel;
  final String uploadPhotosLabel;
  final bool newVoucherEnabled;
  final VoidCallback onNewVoucher;
  final VoidCallback onPhotosUpload;
  final bool photosUploadEnabled;
  final AppColors colors;
  final AppText textTheme;

  @override
  Widget build(BuildContext context) {
    final label = onPhotosTab ? uploadPhotosLabel : newVoucherLabel;
    final icon = onPhotosTab
        ? Icons.add_photo_alternate_outlined
        : Icons.receipt_long_outlined;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: FloatingActionButton.extended(
        key: ValueKey<bool>(onPhotosTab),
        heroTag: 'project_detail_context_fab',
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        elevation: 2,
        highlightElevation: 4,
        onPressed: onPhotosTab
            ? photosUploadEnabled
                ? onPhotosUpload
                : null
            : newVoucherEnabled
                ? onNewVoucher
                : null,
        icon: Icon(icon, size: 22),
        label: Text(
          label,
          key: const Key('project_detail_bottom_primary_label'),
          style: textTheme.bodyEmphasis.copyWith(
            color: colors.onPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _ProjectDetailTabScroll extends StatelessWidget {
  const _ProjectDetailTabScroll({
    required this.storageKey,
    required this.horizontalGutter,
    required this.extraBottomPadding,
    required this.child,
  });

  final String storageKey;
  final double horizontalGutter;
  final double extraBottomPadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return CustomScrollView(
          key: PageStorageKey<String>(storageKey),
          physics: const ClampingScrollPhysics(),
          slivers: [
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(
                horizontalGutter,
                AppSize.spaceMD,
                horizontalGutter,
                AppSize.spaceMD + extraBottomPadding,
              ),
              sliver: SliverToBoxAdapter(child: child),
            ),
          ],
        );
      },
    );
  }
}

class _PinnedTabBarHeader extends SliverPersistentHeaderDelegate {
  _PinnedTabBarHeader({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox(height: height, child: child);
  }

  @override
  bool shouldRebuild(covariant _PinnedTabBarHeader oldDelegate) {
    return oldDelegate.height != height || oldDelegate.child != child;
  }
}