import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/cart/presentation/cart/cart_page.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_upsert/product_upsert_page.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/products/products_page.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_tab_bar_widget.dart';

import '../../../account/presentation/account/account_page.dart';
import '../../../home/presentation/home/home_page.dart';
import '../../../orders/presentation/orders/orders_page.dart';
import '../../../transfer_orders/presentation/transfer_orders/transfer_orders_page.dart';
import '../../core/values/enums/dashboard_page_enum.dart';
import 'providers/dashboard_controller_provider.dart';

class DashboardContent extends ConsumerWidget {
  final employeeItems = [
    AppTabBarItem(
      key: DashboardPageEnum.home.key,
      iconPath: AppAssets.home,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.orders.key,
      iconPath: AppAssets.orders,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.productAdd.key,
      iconPath: AppAssets.boxAdd,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.transferOrders.key,
      iconPath: AppAssets.transferOrders,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.account.key,
      iconPath: AppAssets.account,
    ),
  ];

  final employeePages = {
    DashboardPageEnum.home.key: HomePage(),
    DashboardPageEnum.orders.key: OrdersPage(),
    DashboardPageEnum.productAdd.key: ProductUpsertPage(
      product: null,
      order: null,
      transferOrder: null,
    ),
    DashboardPageEnum.transferOrders.key: TransferOrdersPage(),
    DashboardPageEnum.account.key: AccountPage(),
  };

  final managerItems = [
    AppTabBarItem(
      key: DashboardPageEnum.products.key,
      iconPath: AppAssets.home,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.orders.key,
      iconPath: AppAssets.orders,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.cart.key,
      iconPath: AppAssets.cart,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.transferOrders.key,
      iconPath: AppAssets.transferOrders,
    ),
    AppTabBarItem(
      key: DashboardPageEnum.account.key,
      iconPath: AppAssets.account,
    ),
  ];

  final managerPages = {
    DashboardPageEnum.products.key: ProductsPage(),
    DashboardPageEnum.orders.key: OrdersPage(),
    DashboardPageEnum.cart.key: CartPage(),
    DashboardPageEnum.transferOrders.key: TransferOrdersPage(),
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

    final items = isEmployee ? employeeItems : managerItems;
    final pages = isEmployee ? employeePages : managerPages;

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
