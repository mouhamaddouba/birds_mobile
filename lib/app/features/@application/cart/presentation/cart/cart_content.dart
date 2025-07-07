import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/cart/presentation/cart/providers/cart_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/core/values/enums/dashboard_page_enum.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';

import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_dimensions.dart';
import '../../../../../global_widgets/app_button_widget.dart';
import '../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../global_widgets/app_progress_widget.dart';
import 'widgets/views/cart_branch_view.dart';
import 'widgets/views/cart_grid_view.dart';
import 'widgets/views/cart_repo_view.dart';

class CartContent extends ConsumerWidget {
  const CartContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      cartControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final isLoading = ref.watch(
      cartControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Branch
        CartBranchView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Repo
        CartRepoView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Progress
        if (isLoading) AppProgressWidget(),

        // Products
        if (!isLoading && viewModels.isNotEmpty)
          CartGridView(
            productsViewModels: viewModels,
          ),

        // Space
        Gap(
          AppDimensions.marginOrPadding20,
        ),

        // Continue
        if (!isLoading && viewModels.isNotEmpty)
          AppButtonWidget(
            text: 'متابعة'.hardcoded,
            textColor: AppColors.white01,
            width: double.infinity,
            height: AppDimensions.height36,
            color: AppColors.orange01,
            isaAfterTextIconExpanded: true,
            afterTextIcon: AppIconWidget(
              iconData: Icons.arrow_forward_ios,
              color: AppColors.white01,
              size: AppDimensions.iconSize17,
            ),
            onPressed: () async {
              final controller = ref.read(
                cartControllerProvider.notifier,
              );
              controller.insert(
                onSuccess: (
                  String message,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: DialogTypeEnum.success,
                    onOk: () {
                      context.pop();

                      final dashboardController = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      dashboardController.updateCurrentPageKey(
                        value: DashboardPageEnum.orders.key,
                      );
                    },
                  );
                },
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            },
            isGradient: false,
          ),

        // Space
        Gap(
          AppDimensions.marginOrPadding200,
        ),
      ],
    );
  }
}
