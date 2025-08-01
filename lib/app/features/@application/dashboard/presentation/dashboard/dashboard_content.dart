import 'package:bird_matching_app/app/features/@application/birds/birds/birds_page.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/vaccines_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_tab_bar_widget.dart';
import '../../../account/presentation/account/account_page.dart';
import '../../../articles/presentation/articles/articles_page.dart';
import '../../../health_dashboard/presentaion/health_dashboard_page.dart';
import '../../../health_dashboard/presentation/health_dashboard/health_dashboard_page.dart';
import '../../core/values/enums/dashboard_page_enum.dart';
import 'providers/dashboard_controller_provider.dart';

class DashboardContent extends ConsumerWidget {
  final employeeItems = [
    // AppTabBarItem(
    //   key: DashboardPageEnum.health.key,
    //   iconPath: AppAssets.bird,
    // ),
    AppTabBarItem(
      key: DashboardPageEnum.birds.key,
      iconPath: AppAssets.bird,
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

  final employeePages = {
    // DashboardPageEnum.health.key: HealthDashboardPage(),
    DashboardPageEnum.birds.key: BirdsPage(),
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
    final isEmployee = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    if (isEmployee == null) {
      return const SizedBox.shrink();
    }

    final currentPageKey = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.currentPageKey,
      ),
    );

    final items = employeeItems;
    final pages = employeePages;

    final selectedIndex = items.indexWhere(
      (element) => element.key == currentPageKey,
    );

    return AppBasePage(
      content: pages[currentPageKey]!,
      bottomNavigationBar: AppTabBarWidget(
        backgroundColor: AppColors.black00,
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
      withHorizontalPadding: false,
      overlapSystemBars: true,
    );
  }
}
