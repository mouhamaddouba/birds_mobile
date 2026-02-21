import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/core/values/constants/enums/date_time_type_enum.dart';

import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../providers/foster_schedule_controller_provider.dart';

class ManageEggDatesDialog extends HookConsumerWidget {
  final Bird bird;

  const ManageEggDatesDialog({
    super.key,
    required this.bird,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Current state containing a copy of egg dates we are editing
    final currentEggDates = useState<List<String>>(List.from(bird.eggDates ?? []));

    // The date input value
    final selectedDate = useState<DateTime?>(null);

    final isAddingDate = ref.watch(fosterScheduleControllerProvider.select((value) => value.isAddingDate));
    final isRemovingDate = ref.watch(fosterScheduleControllerProvider.select((value) => value.isRemovingDate));
    final isReleasingEgg = ref.watch(fosterScheduleControllerProvider.select((value) => value.isReleasingEgg));
    final isFetchingDates = ref.watch(fosterScheduleControllerProvider.select((value) => value.isFetchingDates));

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: AppDimensions.marginOrPadding16),
      child: AppContainerWidget(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTextWidget(
                  '${context.localization.manageEggDates} - ${bird.cageNumber != null ? 'Cage ${bird.cageNumber}' : bird.ringNumber}',
                  fontSize: AppDimensions.fontSize18,
                  fontWeight: FontWeight.w700,
                ),
                AppIconWidget(
                  onTap: () => Navigator.of(context).pop(),
                  iconData: Icons.close,
                  color: AppColors.gray09,
                  size: AppDimensions.iconSize24,
                ),
              ],
            ),
            const Divider(height: AppDimensions.marginOrPadding32),

            // Subtitle
            AppTextWidget(
              context.localization.addOwnEggDate,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w600,
            ),
            const Gap(AppDimensions.marginOrPadding04),
            AppTextWidget(
              context.localization.addEggDateSubtitle,
              fontSize: AppDimensions.fontSize14,
              textColor: AppColors.gray09,
            ),
            const Gap(AppDimensions.marginOrPadding16),

            // Picker Input + Add Button
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: AppDateTimePickWidget(
                    dateTime: selectedDate.value,
                    withTime: false,
                    withBorder: true,
                    backgroundColor: context.theme.scaffoldBackgroundColor,
                    borderColor: AppColors.gray07,
                    height: AppDimensions.fieldHeight48,
                    backgroundHorizontalPadding: AppDimensions.marginOrPadding12,
                    formatType: DateTimeTypeEnum.dateFormat05,
                    onChange: (DateTime? picked) {
                      selectedDate.value = picked;
                    },
                  ),
                ),
                const Gap(AppDimensions.marginOrPadding12),
                AppButtonWidget(
                  text: isAddingDate ? '${context.localization.add}...' : context.localization.add,
                  radius: AppDimensions.radius08,
                  height: AppDimensions.fieldHeight48,
                  disabled: isAddingDate || selectedDate.value == null,
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: AppDimensions.marginOrPadding24),
                  onPressed: isAddingDate || selectedDate.value == null
                      ? null
                      : () {
                          final dateStr = DateFormat('yyyy-MM-dd').format(selectedDate.value!);
                          if (!currentEggDates.value.contains(dateStr)) {
                            final controller = ref.read(fosterScheduleControllerProvider.notifier);

                            // If the bird previously had no dates and we currently have no dates,
                            // we can try atomic Add. Otherwise, we do a bulk update of the new array.
                            if ((bird.eggDates == null || bird.eggDates!.isEmpty) && currentEggDates.value.isEmpty) {
                              controller.addEggDate(
                                bird: bird,
                                eggDate: dateStr,
                                onSuccess: () async {
                                  final updatedList = List<String>.from(currentEggDates.value)..add(dateStr);
                                  updatedList.sort((a, b) => a.compareTo(b));
                                  currentEggDates.value = updatedList;
                                  selectedDate.value = null;
                                },
                                onFailure: (message, dialogTypeEnum) async {
                                  context.showAlertDialog(
                                    message: message,
                                    dialogTypeEnum: dialogTypeEnum,
                                  );
                                },
                              );
                            } else {
                              final updatedList = List<String>.from(
                                currentEggDates.value,
                              )..add(
                                  dateStr,
                                );
                              updatedList.sort(
                                (a, b) => a.compareTo(b),
                              );

                              controller.updateEggDates(
                                bird: bird,
                                eggDates: updatedList,
                                onSuccess: () async {
                                  currentEggDates.value = updatedList;
                                  selectedDate.value = null;
                                },
                                onFailure: (message, dialogTypeEnum) async {
                                  context.showAlertDialog(
                                    message: message,
                                    dialogTypeEnum: dialogTypeEnum,
                                  );
                                },
                              );
                            }
                          }
                        },
                ),
              ],
            ),

            const Gap(AppDimensions.marginOrPadding24),

            // Chips list
            if (currentEggDates.value.isNotEmpty)
              Wrap(
                spacing: AppDimensions.marginOrPadding08,
                runSpacing: AppDimensions.marginOrPadding08,
                children: currentEggDates.value.map((date) {
                  return AppContainerWidget(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.marginOrPadding12,
                      vertical: AppDimensions.marginOrPadding04,
                    ),
                    color: Colors.cyan.shade400,
                    borderRadius: AppDimensions.radius100,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppTextWidget(
                          date,
                          textColor: Colors.white,
                          fontSize: AppDimensions.fontSize14,
                        ),
                        const Gap(AppDimensions.marginOrPadding04),
                        AppIconWidget(
                          iconData: Icons.close,
                          size: 16,
                          color: Colors.white,
                          onTap: () {
                            if (isRemovingDate) return;
                            final controller = ref.read(fosterScheduleControllerProvider.notifier);
                            controller.removeEggDate(
                              bird: bird,
                              eggDate: date,
                              onSuccess: () async {
                                final updatedList = List<String>.from(currentEggDates.value)..remove(date);
                                currentEggDates.value = updatedList;
                              },
                              onFailure: (message, dialogTypeEnum) async {
                                context.showAlertDialog(
                                  message: message,
                                  dialogTypeEnum: dialogTypeEnum,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

            const Gap(AppDimensions.marginOrPadding32),

            // Save Changes actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (currentEggDates.value.isNotEmpty) ...[
                  AppButtonWidget(
                    text: isReleasingEgg ? '${context.localization.releaseEgg}...' : context.localization.releaseEgg,
                    disabled: isReleasingEgg,
                    isBordered: true,
                    borderColor: context.theme.primaryColor,
                    textColor: context.theme.primaryColor,
                    radius: AppDimensions.radius08,
                    padding: const EdgeInsetsDirectional.symmetric(horizontal: AppDimensions.marginOrPadding24),
                    onPressed: () {
                      final controller = ref.read(fosterScheduleControllerProvider.notifier);
                      controller.releaseEgg(
                          birdId: bird.id,
                          onSuccess: () async {
                            Navigator.of(context).pop();
                          },
                          onFailure: (message, dialogTypeEnum) async {
                            context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogTypeEnum,
                            );
                          });
                    },
                  ),
                  const Gap(AppDimensions.marginOrPadding12),
                ],
                AppButtonWidget(
                  text: isFetchingDates ? '...' : context.localization.save,
                  disabled: isFetchingDates,
                  radius: AppDimensions.radius08,
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: AppDimensions.marginOrPadding24),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
