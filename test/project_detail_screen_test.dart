import 'dart:async';

import 'package:bnood/core/account/account_office_providers.dart';
import 'package:bnood/core/services/config/theme/app_theme.dart';
import 'package:bnood/core/ui/widgets/buttons/app_button.dart';
import 'package:bnood/core/domain/ledger/ledger_entities.dart';
import 'package:bnood/core/ui/widgets/skeleton/skeleton.dart';
import 'package:bnood/features/clients/presentation/models/client_detail_snapshot.dart';
import 'package:bnood/features/projects/domain/project_detail_params.dart';
import 'package:bnood/features/projects/data/project_photo_models.dart';
import 'package:bnood/features/projects/presentation/providers/project_detail_provider.dart';
import 'package:bnood/features/projects/presentation/providers/project_photos_provider.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/home/presentation/widgets/home_section_header.dart';
import 'package:bnood/features/projects/presentation/screens/project_detail_screen.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_framework/responsive_framework.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('project detail shows skeleton on first load', (tester) async {
    final gate = Completer<ClientDetailSnapshot>();

    await tester.pumpWidget(
      ProviderScope(
        overrides: _detailOverrides(
          projectDetailProvider.overrideWith(
            () => _PendingDetailNotifier(gate.future),
          ),
        ),
        child: MaterialApp(
          theme: AppFoundationTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ProjectDetailScreen(clientId: 'c1', projectId: 'p1'),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Skeleton), findsWidgets);
  });

  testWidgets('project detail renders remaining negative in EN', (tester) async {
    final now = DateTime.utc(2026, 11, 1);
    final snap = ClientDetailSnapshot(
      client: Client(
        id: 'c1',
        workspaceId: 'w',
        name: 'Tower B',
        phone: '01012345678',
        createdAt: now,
        updatedAt: now,
      ),
      project: Project(
        id: 'p1',
        workspaceId: 'w',
        clientId: 'c1',
        name: 'Villa',
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
      receivedPiastres: 50000,
      spentPiastres: 80000,
      estimatedProfitPiastres: null,
      craftsmanPreviews: const [],
      topItems: const [],
      latestMovements: const [],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: _detailOverrides(
          projectDetailProvider.overrideWith(() => _StubDetailNotifier(snap)),
        ),
        child: MaterialApp(
          theme: AppFoundationTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ProjectDetailScreen(clientId: 'c1', projectId: 'p1'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('Villa'), findsWidgets);
    expect(find.text('Tower B'), findsWidgets);
    expect(find.text('Remaining'), findsOneWidget);
    expect(
      find.byKey(const Key('client_detail_action_receive')),
      findsOneWidget,
    );
    expect(find.byType(Skeleton), findsNothing);
  });

  testWidgets('phone layout shows four equal tabs in order', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final now = DateTime.utc(2026, 11, 1);
    final snap = ClientDetailSnapshot(
      client: Client(
        id: 'c1',
        workspaceId: 'w',
        name: 'Tower B',
        phone: '01012345678',
        createdAt: now,
        updatedAt: now,
      ),
      project: Project(
        id: 'p1',
        workspaceId: 'w',
        clientId: 'c1',
        name: 'Villa',
        status: 'active',
        createdAt: now,
        updatedAt: now,
      ),
      receivedPiastres: 50000,
      spentPiastres: 80000,
      estimatedProfitPiastres: null,
      craftsmanPreviews: const [],
      supplierPreviews: const [],
      topItems: const [],
      latestMovements: const [],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: _detailOverrides(
          projectDetailProvider.overrideWith(() => _StubDetailNotifier(snap)),
        ),
        child: MaterialApp(
          theme: AppFoundationTheme.light(),
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => ResponsiveBreakpoints.builder(
            breakpoints: const [
              Breakpoint(start: 0, end: 450, name: MOBILE),
              Breakpoint(start: 451, end: 1023, name: TABLET),
              Breakpoint(start: 1024, end: double.infinity, name: DESKTOP),
            ],
            child: child ?? const SizedBox.shrink(),
          ),
          home: const ProjectDetailScreen(clientId: 'c1', projectId: 'p1'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(HomeSectionHeader), findsNothing);

    final tabBarFinder = find.byType(TabBar);
    final tabBar = tester.widget<TabBar>(tabBarFinder);
    expect(tabBar.tabs.length, 4);
    expect(tabBar.isScrollable, isFalse);
    expect(
      find.descendant(of: tabBarFinder, matching: find.text('البنود')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: tabBarFinder,
        matching: find.text('الموردين والصنايعية'),
      ),
      findsOneWidget,
    );
    expect(find.byType(SegmentedButton), findsNothing);
    expect(
      find.byKey(const Key('project_detail_providers_filter_all')),
      findsNothing,
    );
    expect(
      find.descendant(of: tabBarFinder, matching: find.text('الحركات')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: tabBarFinder, matching: find.text('الصور')),
      findsOneWidget,
    );

    final tabBarTopBefore = tester.getTopLeft(tabBarFinder).dy;
    await tester.drag(find.byType(NestedScrollView), const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 400));
    final tabBarTopAfter = tester.getTopLeft(tabBarFinder).dy;
    expect(tabBarTopAfter, lessThan(tabBarTopBefore));
    expect(
      find.byType(SliverPersistentHeader),
      findsWidgets,
    );

    final tabController = tabBar.controller!;
    expect(find.text('سند جديد'), findsOneWidget);

    Future<void> expectCenteredSeeAll(Key key) async {
      final seeAll = find.byKey(key);
      expect(seeAll, findsOneWidget);
      expect(
        tester.widget<AppButton>(seeAll).style,
        AppButtonStyle.text,
      );
      final seeAllCenterX = tester.getRect(seeAll).center.dx;
      final viewportCenterX =
          tester.getRect(find.byType(Scaffold)).center.dx;
      expect(seeAllCenterX, closeTo(viewportCenterX, 12));
    }

    tabController.animateTo(0);
    await tester.pumpAndSettle();
    await expectCenteredSeeAll(const Key('project_detail_tab_see_all_items'));

    tabController.animateTo(1);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('project_detail_providers_filter_all')),
      findsOneWidget,
    );
    expect(find.byType(SegmentedButton), findsNothing);
    await tester.tap(
      find.byKey(const Key('project_detail_providers_filter_craftsmen')),
    );
    await tester.pumpAndSettle();
    await expectCenteredSeeAll(
      const Key('project_detail_tab_see_all_craftsmen'),
    );

    tabController.animateTo(2);
    await tester.pumpAndSettle();
    await expectCenteredSeeAll(
      const Key('project_detail_tab_see_all_movements'),
    );

    tabController.animateTo(3);
    await tester.pumpAndSettle();
    expect(find.text('رفع صور'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(
      tester.widget<FloatingActionButton>(find.byType(FloatingActionButton))
          .onPressed,
      isNotNull,
    );
  });

  testWidgets('manage permission shows overflow menu not grid delete', (
    tester,
  ) async {
    final snap = _sampleSnapshot();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          officeAccountPermissionsProvider.overrideWithValue(
            OfficeAccountPermissions.office(
              const OfficeMembership(
                id: 'o1',
                name: 'Office',
                readOnly: false,
                permissionKeys: [
                  OfficePermissionKeys.projectsManage,
                  OfficePermissionKeys.clientMoney,
                  OfficePermissionKeys.voucherCreate,
                ],
              ),
            ),
          ),
          projectDetailProvider.overrideWith(() => _StubDetailNotifier(snap)),
          projectPhotosProvider.overrideWith(_StubPhotosNotifier.new),
        ],
        child: MaterialApp(
          theme: AppFoundationTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: HomeFoundationScope(
            child: const ProjectDetailScreen(clientId: 'c1', projectId: 'p1'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byKey(const Key('project_detail_overflow')), findsOneWidget);
    expect(find.byKey(const Key('client_detail_action_delete')), findsNothing);

    final gridRow = find.ancestor(
      of: find.byKey(const Key('client_detail_action_receive')),
      matching: find.byType(Row),
    );
    expect(gridRow, findsOneWidget);
  });

  testWidgets('action grid shows four tiles in one row on narrow AR phone', (
    tester,
  ) async {
    final snap = _sampleSnapshot();
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          officeAccountPermissionsProvider.overrideWithValue(
            OfficeAccountPermissions.office(
              const OfficeMembership(
                id: 'o1',
                name: 'Office',
                readOnly: false,
                permissionKeys: [
                  OfficePermissionKeys.projectsManage,
                  OfficePermissionKeys.clientMoney,
                  OfficePermissionKeys.voucherCreate,
                ],
              ),
            ),
          ),
          projectDetailProvider.overrideWith(() => _StubDetailNotifier(snap)),
          projectPhotosProvider.overrideWith(_StubPhotosNotifier.new),
        ],
        child: MaterialApp(
          theme: AppFoundationTheme.light(),
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: HomeFoundationScope(
            child: const ProjectDetailScreen(clientId: 'c1', projectId: 'p1'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    const actionKeys = [
      Key('client_detail_action_receive'),
      Key('client_detail_action_spend'),
      Key('client_detail_action_statement'),
      Key('client_detail_action_archive'),
    ];
    final gridRow = find.ancestor(
      of: find.byKey(actionKeys.first),
      matching: find.byType(Row),
    );
    expect(gridRow, findsOneWidget);
    for (final key in actionKeys) {
      expect(
        find.descendant(of: gridRow, matching: find.byKey(key)),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });
}

List<Override> _detailOverrides(Override detailOverride) => [
      detailOverride,
      projectPhotosProvider.overrideWith(_StubPhotosNotifier.new),
    ];

ClientDetailSnapshot _sampleSnapshot() {
  final now = DateTime.utc(2026, 11, 1);
  return ClientDetailSnapshot(
    client: Client(
      id: 'c1',
      workspaceId: 'w',
      name: 'Tower B',
      phone: '01012345678',
      createdAt: now,
      updatedAt: now,
    ),
    project: Project(
      id: 'p1',
      workspaceId: 'w',
      clientId: 'c1',
      name: 'Villa',
      status: 'active',
      createdAt: now,
      updatedAt: now,
    ),
    receivedPiastres: 50000,
    spentPiastres: 80000,
    estimatedProfitPiastres: null,
    craftsmanPreviews: const [],
    topItems: const [],
    latestMovements: const [],
  );
}

class _PendingDetailNotifier extends ProjectDetailNotifier {
  _PendingDetailNotifier(this._future);

  final Future<ClientDetailSnapshot> _future;

  @override
  Future<ClientDetailSnapshot> build(ProjectDetailParams arg) => _future;
}

class _StubDetailNotifier extends ProjectDetailNotifier {
  _StubDetailNotifier(this.snapshot);

  final ClientDetailSnapshot snapshot;

  @override
  Future<ClientDetailSnapshot> build(ProjectDetailParams arg) async => snapshot;
}

class _StubPhotosNotifier extends ProjectPhotosNotifier {
  @override
  Future<ProjectPhotosPage> build(ProjectPhotosQuery arg) async {
    return const ProjectPhotosPage(
      photos: [],
      quota: ProjectPhotoQuota(used: 0, cap: 50, canAdd: true),
    );
  }
}