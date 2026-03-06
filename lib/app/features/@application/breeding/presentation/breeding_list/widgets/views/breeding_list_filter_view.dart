import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import '../../providers/breeding_list_controller_provider.dart';

/// Sentinel value meaning "All Seasons".
const int _allSeasonsValue = -1;

class BreedingListFilterView extends ConsumerWidget {
  const BreedingListFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      breedingListControllerProvider,
    );
    final controller = ref.read(
      breedingListControllerProvider.notifier,
    );

    final dropdownItems = <int>[_allSeasonsValue, ...state.seasons];
    final currentValue = state.selectedSeason ?? _allSeasonsValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          context.localization.breedingSeason,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w600,
        ),
        const Gap(AppDimensions.marginOrPadding08),
        AppDropDownWidget<int>(
          items: dropdownItems,
          value: currentValue,
          selectedItem: _buildSelectedItemWidget(
            context: context,
            text: state.selectedSeason?.toString() ?? context.localization.allSeasons,
          ),
          builder: (
            context,
            index,
          ) {
            final item = dropdownItems[index];
            return _buildDropdownItemWidget(
              context: context,
              text: item == _allSeasonsValue ? context.localization.allSeasons : item.toString(),
            );
          },
          onChanged: (val) {
            if (val == _allSeasonsValue) {
              controller.clearSeason(
                onFailure: (
                  message,
                  dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            } else if (val != null) {
              controller.updateSeason(
                val,
                onFailure: (
                  message,
                  dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            }
          },
        ),
        const Gap(AppDimensions.marginOrPadding12),
        // Set Box Limit Button
        AppButtonWidget(
          text: context.localization.setBoxLimit,
          isBordered: true,
          borderColor: context.theme.dividerColor,
          textColor: AppColors.black01,
          onPressed: () {
            _showSetBoxLimitDialog(
              context: context,
              ref: ref,
              season: state.selectedSeason ?? DateTime.now().year,
              boxLimit: state.boxLimit,
            );
          },
        ),
      ],
    );
  }

  void _showSetBoxLimitDialog({
    required BuildContext context,
    required WidgetRef ref,
    required int season,
    int? boxLimit,
  }) {
    final textController = TextEditingController(
      text: boxLimit?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (
        dialogContext,
      ) {
        return AppDefaultDialogWidget(
          title: context.localization.setBoxLimitForSeason(
            season.toString(),
          ),
          onClose: () {
            context.pop();
          },
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextWidget(
                context.localization.boxLimit,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w500,
              ),
              const Gap(
                AppDimensions.marginOrPadding08,
              ),
              AppTextFieldWidget(
                textController: textController,
                text: boxLimit?.toString() ?? '',
                keyboardType: TextInputType.number,
                hintText: context.localization.typeHere,
                backgroundColor: context.theme.scaffoldBackgroundColor,
              ),
            ],
          ),
          textCancel: context.localization.cancel,
          textOk: context.localization.save,
          onCancel: () {
            context.pop();
          },
          onOk: () {
            final limit = int.tryParse(
              textController.text,
            );
            if (limit != null) {
              context.pop();
              final controller = ref.read(
                breedingListControllerProvider.notifier,
              );
              controller.setBoxLimit(
                limit,
                onFailure: (
                  message,
                  dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
                onSuccess: () {},
              );
            }
          },
        );
      },
    );
  }

  Widget _buildSelectedItemWidget({
    required BuildContext context,
    required String text,
  }) {
    return AppContainerWidget(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding08,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.theme.dividerColor,
        ),
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTextWidget(
            text,
          ),
          const AppIconWidget(
            iconData: Icons.arrow_drop_down,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownItemWidget({
    required BuildContext context,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding12,
      ),
      child: AppTextWidget(
        text,
      ),
    );
  }
}
