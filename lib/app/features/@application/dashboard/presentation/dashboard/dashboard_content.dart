import 'package:birds_mobile/app/features/@application/birds/birds/birds_page.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_list/breeding_list_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/motion/app_bottom_inset.dart';
import 'package:birds_mobile/app/core/motion/app_tab_switcher.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_tab_bar_widget.dart';
import '../../../account/presentation/account/account_page.dart';
import '../../../articles/presentation/articles/articles_page.dart';
import '../../../health_dashboard/presentation/health_dashboard/health_dashboard_page.dart';
import '../../core/values/enums/dashboard_page_enum.dart';
import 'providers/dashboard_controller_provider.dart';

class DashboardContent extends ConsumerWidget {
  final items = [
    AppTabBarItem(
      key: DashboardPageEnum.birds.key,
      iconPath: AppAssets.bird,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.breeding.key,
      iconData: Icons.list_alt_rounded,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.health.key,
      iconData: Icons.health_and_safety_outlined,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.article.key,
      iconPath: AppAssets.article,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.account.key,
      iconPath: AppAssets.account,
    ),
  ];

  final pages = {
    DashboardPageEnum.birds.key: BirdsPage(),
    DashboardPageEnum.breeding.key: BreedingListPage(),
    DashboardPageEnum.health.key: HealthDashboardPage(),
    DashboardPageEnum.article.key: ArticlesPage(),
    DashboardPageEnum.account.key: AccountPage(),
  };

  DashboardContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final currentPageKey = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.currentPageKey,
      ),
    );

    final selectedIndex = items.indexWhere(
      (element) => element.key == currentPageKey,
    );

    final mediaQuery = MediaQuery.of(
      context,
    );

    return AppBasePage(
      content: Stack(
        children: [
          // Pages: leave room for the floating tab bar at the bottom.
          Positioned.fill(
            child: MediaQuery(
              data: mediaQuery.copyWith(
                padding: mediaQuery.padding.copyWith(
                  bottom: mediaQuery.padding.bottom + AppTabBarWidget.occupiedHeight,
                ),
              ),
              child: AppBottomInset(
                value: AppTabBarWidget.occupiedHeight,
                child: AppTabSwitcher(
                  pageKey: currentPageKey,
                  child: pages[currentPageKey]!,
                ),
              ),
            ),
          ),

          // Floating tab bar
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            child: AppTabBarWidget(
              items: items,
              selectedIndex: selectedIndex,
              selectedKey: currentPageKey,
              onTap: (
                String key,
                int index,
              ) {
                final controller = ref.read(
                  dashboardControllerProvider.notifier,
                );
                controller.updateCurrentPageKey(
                  value: key,
                );
              },
            ),
          ),
        ],
      ),
      withHorizontalPadding: false,
      overlapSystemBars: false,
    );
  }
}
