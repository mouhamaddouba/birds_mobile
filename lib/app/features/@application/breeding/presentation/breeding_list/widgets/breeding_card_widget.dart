import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:gap/gap.dart';
import '../view_models/breeding_view_model.dart';
import '../routing/breeding_routing.dart';
import '../providers/breeding_list_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/breeding_status_enum.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/breeding_status_translation_provider.dart';

class BreedingCardWidget extends ConsumerWidget {
  final BreedingViewModel viewModel;

  const BreedingCardWidget({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final breeding = viewModel.data;

    return AppRippleWidget(
      onTap: () {
        context.breedingToUpsertBreeding(id: breeding.id);
      },
      onLongPress: () {
        _showOptionsSheet(
          context: context,
          ref: ref,
        );
      },
      child: AppContainerWidget(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding12,
        ),
        borderRadius: AppDimensions.radius12,
        shadowBottom: true,
        shadowEnd: true,
        shadowColor: AppColors.black01.applyOpacity(
          value: 0.08,
        ),
        shadowBlurRadius: 4,
        shadowSpreadRadius: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Pair names + Box number badge
            Row(
              children: [
                // Box number badge
                AppContainerWidget(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding08,
                    vertical: AppDimensions.marginOrPadding04,
                  ),
                  color: context.theme.primaryColor.applyOpacity(
                    value: AppConstants.opacity_01,
                  ),
                  borderRadius: AppDimensions.radius04,
                  child: AppTextWidget(
                    '#${breeding.boxNumber}',
                    textColor: context.theme.primaryColor,
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(AppDimensions.marginOrPadding08),
                // Pair info
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.male,
                        size: AppDimensions.iconSize16,
                        color: AppColors.blue,
                      ),
                      const Gap(2),
                      Flexible(
                        child: AppTextWidget(
                          breeding.cockBird?.ringNumber ?? breeding.cockBirdId.toString(),
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding04,
                        ),
                        child: AppTextWidget(
                          '×',
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Icon(
                        Icons.female,
                        size: AppDimensions.iconSize16,
                        color: AppColors.red03,
                      ),
                      const Gap(2),
                      Flexible(
                        child: AppTextWidget(
                          breeding.henBird?.ringNumber ?? breeding.henBirdId.toString(),
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: AppDimensions.marginOrPadding24),
            // Bottom row: Date + Status + Youngsters
            Row(
              children: [
                // Mating date
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      const AppIconWidget(
                        iconData: Icons.calendar_today,
                        size: 14,
                        color: AppColors.gray09,
                      ),
                      const Gap(4),
                      Flexible(
                        child: AppTextWidget(
                          _formatDateOnly(breeding.matingDate),
                          fontSize: AppDimensions.fontSize12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status chip
                Consumer(
                  builder: (context, ref, child) {
                    final statusEnum = BreedingStatusEnum.fromKey(breeding.pairStatus);
                    return AppTextWidget(
                      ref.read(
                        breedingStatusTranslationProvider(breeding.pairStatus),
                      ),
                      textColor: statusEnum.textColor,
                      backgroundColor: statusEnum.color,
                      withBackground: true,
                      isChip: true,
                      fontSize: AppDimensions.fontSize12,
                    );
                  },
                ),
                const Gap(AppDimensions.marginOrPadding08),
                // Youngsters count
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (breeding.youngstersCount > 0)
                      AppContainerWidget(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding08,
                          vertical: AppDimensions.marginOrPadding04,
                        ),
                        color: Colors.green.applyOpacity(value: 0.15),
                        borderRadius: AppDimensions.radius12,
                        child: AppTextWidget(
                          '${breeding.youngstersCount}',
                          textColor: Colors.green.shade800,
                          fontSize: AppDimensions.fontSize12,
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    else
                      AppTextWidget(
                        '-',
                        fontSize: AppDimensions.fontSize12,
                        textColor: AppColors.gray09,
                      ),
                    const Gap(4),
                    AppTextWidget(
                      context.localization.youngsters,
                      fontSize: AppDimensions.fontSize12,
                      textColor: AppColors.gray09,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateOnly(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '-';
    if (dateString.contains('T')) {
      return dateString.split('T').first;
    }
    if (dateString.contains(' ')) {
      return dateString.split(' ').first;
    }
    return dateString;
  }

  Future<void> _showOptionsSheet({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: GeneralOperationSheetView(
        withDelete: true,
        onDelete: () async {
          context.pop();

          await context.showAlertDialog(
            message: context.localization.deleteBreedingConfirmation,
            dialogTypeEnum: DialogTypeEnum.danger,
            textOk: context.localization.delete,
            onCancel: () {
              context.pop();
            },
            onOk: () async {
              context.pop();

              final controller = ref.read(
                breedingListControllerProvider.notifier,
              );
              await controller.deleteBreeding(
                id: viewModel.data.id,
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
                onSuccess: () {},
              );
            },
          );
        },
      ),
    );
  }
}
