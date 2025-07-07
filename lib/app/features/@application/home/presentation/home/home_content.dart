import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/core/values/enums/dashboard_page_enum.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';

import 'widgets/home_item_widget.dart';

class HomeContent extends ConsumerWidget {
  const HomeContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final dashboardController = ref.read(
      dashboardControllerProvider.notifier,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Add product
        HomeItemWidget(
          text: 'إضافة منتج'.hardcoded,
          iconPath: AppAssets.homeAdd,
          count: 0,
          onTap: () {
            dashboardController.updateCurrentPageKey(
              value: DashboardPageEnum.productAdd.key,
            );
          },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Add product
        HomeItemWidget(
          text: 'الطلبات'.hardcoded,
          iconPath: AppAssets.homeOrders,
          count: 0,
          onTap: () {
            dashboardController.updateCurrentPageKey(
              value: DashboardPageEnum.orders.key,
            );
          },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Add product
        HomeItemWidget(
          text: 'طلبات النقل'.hardcoded,
          iconPath: AppAssets.homeTransfer,
          count: 0,
          onTap: () {
            dashboardController.updateCurrentPageKey(
              value: DashboardPageEnum.transferOrders.key,
            );
          },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Add product
        HomeItemWidget(
          text: 'الحساب'.hardcoded,
          iconPath: AppAssets.homeAccount,
          count: 0,
          onTap: () {
            dashboardController.updateCurrentPageKey(
              value: DashboardPageEnum.account.key,
            );
          },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding100,
        ),
      ],
    );
  }
}
