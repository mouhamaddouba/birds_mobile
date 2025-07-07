import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/routing/app_router_utils.dart';

import '../../../../../../../../core/values/app_colors.dart';
import '../../../../../../../../global_widgets/app_text_field_widget.dart';
import '../../../hooks/transfer_orders_new_description_hook.dart';
import '../../../hooks/transfer_orders_new_type_hook.dart';
import '../../../providers/transfer_orders_controller_provider.dart';
import '../../../ui/transfer_orders_ui_state.dart';
import 'transfer_orders_new_branch_view.dart';
import 'transfer_orders_new_repo_view.dart';
import 'transfer_orders_new_source_branch_view.dart';

class TransferOrdersNewView extends HookConsumerWidget {
  const TransferOrdersNewView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final filterStatus = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.filterStatus,
      ),
    );

    if (filterStatus != newStep01FilterStatus && filterStatus != newStep02FilterStatus) {
      return const SizedBox.shrink();
    }

    final newTransferOrder = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.newTransferOrder,
      ),
    );

    final typeTextEditingController = useTransferOrdersNewType(
      ref: ref,
      initialText: newTransferOrder.type,
    );

    final descriptionTextEditingController = useTransferOrdersNewDescription(
      ref: ref,
      initialText: newTransferOrder.description,
    );

    final isFirstStep = filterStatus == newStep01FilterStatus;

    return Column(
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding60,
        ),

        // Source Branch
        if (isFirstStep) TransferOrdersNewSourceBranchView(),

        // Space
        if (isFirstStep)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Type
        if (isFirstStep)
          AppLabelValueWidget(
            label: 'كتابة نوع الأثاث للنقل'.hardcoded,
            isRequired: false,
            valueWidget: AppTextFieldWidget(
              text: newTransferOrder.type,
              textController: typeTextEditingController,
              fontSize: AppDimensions.fontSize16,
              hintText: 'اكتب نوع الأثاث'.hardcoded,
              maxLines: 3,
              minLines: 3,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.text,
            ),
          ),

        // Space
        if (isFirstStep)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Description
        if (isFirstStep)
          AppLabelValueWidget(
            label: 'اكتب الوصف'.hardcoded,
            valueWidget: AppTextFieldWidget(
              text: newTransferOrder.description,
              textController: descriptionTextEditingController,
              fontSize: AppDimensions.fontSize16,
              hintText: 'اكتب الوصف'.hardcoded,
              maxLines: 10,
              minLines: 6,
              textInputAction: TextInputAction.next,
            ),
          ),

        // Branch
        if (!isFirstStep) TransferOrdersNewBranchView(),

        // Space
        if (!isFirstStep)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Repo
        if (!isFirstStep) TransferOrdersNewRepoView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding40,
        ),

        // Continue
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
              transferOrdersControllerProvider.notifier,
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

                    final state = ref.read(
                      transferOrdersControllerProvider,
                    );
                    final newState = state.copyWith(
                      filterStatus: '',
                    );

                    final controller = ref.read(
                      transferOrdersControllerProvider.notifier,
                    );
                    controller.updateState(
                      newState: newState,
                    );
                    controller.getAll(
                      onFailure: (
                        String message,
                        DialogTypeEnum dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                          onOk: () {
                            AppRouterUtils.router.pop();
                          },
                        );
                      },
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
