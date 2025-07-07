import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/core/values/enums/dashboard_page_enum.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../../global_widgets/app_default_dialog_widget.dart' show DialogTypeEnum;
import '../../../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import '../../hooks/product_upsert_code_hook.dart';
import '../../hooks/product_upsert_color_hook.dart';
import '../../hooks/product_upsert_count_hook.dart';
import '../../hooks/product_upsert_description_hook.dart';
import '../../hooks/product_upsert_name_hook.dart';
import '../../providers/product_upsert_controller_provider.dart';
import 'product_upsert_branch_view.dart';
import 'product_upsert_repo_view.dart';
import 'product_upsert_type_view.dart';

class ProductUpsertFieldsView extends HookConsumerWidget {
  const ProductUpsertFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final order = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.order,
      ),
    );

    final product = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.product,
      ),
    );

    if (order != null && product.id == 0) {
      return const SizedBox.shrink();
    }

    final transferOrder = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.transferOrder,
      ),
    );

    final showEmployee = order != null;
    final showBranches = transferOrder != null;

    final nameTextEditingController = useProductUpsertName(
      ref: ref,
      initialText: product.name,
    );

    final codeTextEditingController = useProductUpsertCode(
      ref: ref,
      initialText: product.code,
    );

    final colorTextEditingController = useProductUpsertColor(
      ref: ref,
      initialText: product.color,
    );

    final countTextEditingController = useProductUpsertCount(
      ref: ref,
      initialText: product.count.toString(),
    );

    final descriptionTextEditingController = useProductUpsertDescription(
      ref: ref,
      initialText: product.description,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Transfer branches
        if (transferOrder != null)
          AppTextWidget(
            transferOrder.orderTitle,
          ),

        // Space
        if (transferOrder != null)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Repo
        ProductUpsertRepoView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Branch
        ProductUpsertBranchView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Type
        ProductUpsertTypeView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Name
        AppLabelValueWidget(
          label: 'الاسم'.hardcoded,
          isRequired: true,
          valueWidget: AppTextFieldWidget(
            text: product.name,
            textController: nameTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'أدخل الاسم'.hardcoded,
            textInputAction: TextInputAction.next,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Code
        AppLabelValueWidget(
          label: 'الكود'.hardcoded,
          isRequired: true,
          valueWidget: AppTextFieldWidget(
            text: product.code,
            textController: codeTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'أدخل الكود'.hardcoded,
            textInputAction: TextInputAction.next,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Color
        AppLabelValueWidget(
          label: 'اللون'.hardcoded,
          valueWidget: AppTextFieldWidget(
            text: product.color,
            textController: colorTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'أدخل اللون'.hardcoded,
            textInputAction: TextInputAction.next,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Count
        AppLabelValueWidget(
          label: 'العدد'.hardcoded,
          isRequired: true,
          valueWidget: AppTextFieldWidget(
            text: product.count,
            textController: countTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'أدخل العدد'.hardcoded,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.number,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Description
        AppLabelValueWidget(
          label: 'وصف المنتج'.hardcoded,
          valueWidget: AppTextFieldWidget(
            text: product.description,
            textController: descriptionTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'أدخل الوصف'.hardcoded,
            maxLines: 10,
            minLines: 6,
            textInputAction: TextInputAction.next,
          ),
        ),

        // // Space
        // if (showEmployee)
        //   Gap(
        //     AppDimensions.marginOrPadding10,
        //   ),
        //
        // // Divider
        // if (showEmployee)
        //   AppDividerWidget(
        //     color: AppColors.black06,
        //   ),
        //
        // // Space
        // if (showEmployee)
        //   Gap(
        //     AppDimensions.marginOrPadding10,
        //   ),
        //
        // // Employee name
        // if (showEmployee)
        //   AppLabelValueWidget(
        //     label: 'اسم الموظف'.hardcoded,
        //     valueWidget: AppTextFieldWidget(
        //       fontSize: AppDimensions.fontSize16,
        //       hintText: 'أدخل اسم الموظف'.hardcoded,
        //       textInputAction: TextInputAction.done,
        //     ),
        //   ),
        //
        // // Space
        // if (showEmployee)
        //   Gap(
        //     AppDimensions.marginOrPadding10,
        //   ),
        //
        // // Employee code
        // if (showEmployee)
        //   AppLabelValueWidget(
        //     label: 'كود الموظف'.hardcoded,
        //     valueWidget: AppTextFieldWidget(
        //       fontSize: AppDimensions.fontSize16,
        //       hintText: 'أدخل كود الموظف'.hardcoded,
        //       textInputAction: TextInputAction.done,
        //     ),
        //   ),

        // Space
        Gap(
          AppDimensions.marginOrPadding36,
        ),

        // Submit
        AppButtonWidget(
          text: 'حفظ'.hardcoded,
          isGradient: false,
          color: order == null ? null : AppColors.red05,
          onPressed: () {
            final controller = ref.read(
              productUpsertControllerProvider.notifier,
            );
            controller.upsert(
              onSuccess: (
                String message,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: DialogTypeEnum.success,
                  onOk: () {
                    context.pop();
                    context.pop();

                    final dashboardController = ref.read(
                      dashboardControllerProvider.notifier,
                    );
                    dashboardController.updateCurrentPageKey(
                      value: DashboardPageEnum.home.key,
                    );
                  }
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
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding100,
        ),
      ],
    );
  }
}
