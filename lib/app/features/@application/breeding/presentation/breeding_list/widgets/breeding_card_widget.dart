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
import 'package:birds_mobile/app/features/@application/breeding/domain/entities/breeding.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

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
          AppDimensions.marginOrPadding16,
        ),
        borderRadius: AppDimensions.radius12,
        color: context.theme.scaffoldBackgroundColor,
        border: Border.all(
          color: AppColors.black01.withValues(alpha: 0.05),
          width: 1.2,
        ),
        shadowBottom: true,
        shadowEnd: true,
        shadowColor: AppColors.black01.applyOpacity(
          value: 0.05,
        ),
        shadowBlurRadius: 6,
        shadowSpreadRadius: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Box Badge and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppContainerWidget(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding12,
                    vertical: AppDimensions.marginOrPadding06,
                  ),
                  color: context.theme.primaryColor.applyOpacity(
                    value: 0.1,
                  ),
                  borderRadius: AppDimensions.radius08,
                  child: Row(
                    children: [
                      AppIconWidget(
                        iconData: Icons.grid_view_rounded,
                        size: 18,
                        color: context.theme.primaryColor,
                      ),
                      const Gap(8),
                      AppTextWidget(
                        '#${breeding.boxNumber}',
                        textColor: context.theme.primaryColor,
                        fontSize: AppDimensions.fontSize16,
                        fontWeight: FontWeight.w900,
                      ),
                    ],
                  ),
                ),
                Consumer(
                  builder: (context, ref, child) {
                    final statusEnum = BreedingStatusEnum.fromKey(breeding.pairStatus);
                    return AppRippleWidget(
                      onTap: () {
                        context.breedingToUpsertBreeding(id: breeding.id);
                      },
                      child: AppContainerWidget(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.marginOrPadding12,
                          vertical: AppDimensions.marginOrPadding06,
                        ),
                        borderRadius: AppDimensions.radius08,
                        color: statusEnum.color,
                        child: AppTextWidget(
                          ref.read(
                            breedingStatusTranslationProvider(breeding.pairStatus),
                          ),
                          textColor: statusEnum.textColor,
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const Gap(AppDimensions.marginOrPadding16),

            // Pair Section
            AppContainerWidget(
              padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
              color: AppColors.white05,
              border: Border.all(color: AppColors.black01.withValues(alpha: 0.03)),
              borderRadius: AppDimensions.radius08,
              child: Row(
                children: [
                  Expanded(
                    child: _buildBirdInfo(
                      context: context,
                      label: context.localization.cock,
                      ringNumber: breeding.cockBird?.ringNumber ?? breeding.cockBirdId.toString(),
                      icon: Icons.male,
                      iconColor: AppColors.blue,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.marginOrPadding08),
                    child: AppTextWidget(
                      '×',
                      fontSize: 24,
                      fontWeight: FontWeight.w300,
                      textColor: AppColors.gray11,
                    ),
                  ),
                  Expanded(
                    child: _buildBirdInfo(
                      context: context,
                      label: context.localization.hen,
                      ringNumber: breeding.henBird?.ringNumber ?? breeding.henBirdId.toString(),
                      icon: Icons.female,
                      iconColor: AppColors.red03,
                    ),
                  ),
                ],
              ),
            ),

            const Gap(AppDimensions.marginOrPadding16),

            // Mating Date row
            if (breeding.matingDate != null && breeding.matingDate!.isNotEmpty)
              _buildDataRow(
                context: context,
                label: context.localization.matingDate,
                value: _formatDateOnly(breeding.matingDate),
                icon: Icons.calendar_today_rounded,
                iconColor: AppColors.gray09,
                isMajor: true,
              ),

            const Divider(height: AppDimensions.marginOrPadding24, thickness: 1),

            // Eggs Section
            _buildSectionHeader(context, context.localization.eggDates, Icons.egg_rounded, AppColors.blue),
            const Gap(8),
            _buildDataRow(
              context: context,
              label: context.localization.firstEgg,
              value: _formatDateOnly(breeding.firstEggDate),
              foster: breeding.firstEggFoster?.ringNumber,
            ),
            _buildDataRow(
              context: context,
              label: context.localization.secondEgg,
              value: _formatDateOnly(breeding.secondEggDate),
              foster: breeding.secondEggFoster?.ringNumber,
            ),

            const Gap(AppDimensions.marginOrPadding16),

            // Hatch Section
            _buildSectionHeader(context, context.localization.hatchDates, Icons.child_care_rounded, Colors.green),
            const Gap(8),
            _buildDataRow(
              context: context,
              label: context.localization.firstHatch,
              value: _formatDateOnly(breeding.firstEggHatchDate),
            ),
            _buildDataRow(
              context: context,
              label: context.localization.secondHatch,
              value: _formatDateOnly(breeding.secondEggHatchDate),
            ),

            const Gap(AppDimensions.marginOrPadding16),

            // Youngsters Section
            _buildSectionHeader(context, context.localization.youngsters, Icons.family_restroom_rounded, Colors.orange),
            const Gap(8),
            _buildYoungstersData(context, breeding),
          ],
        ),
      ),
    );
  }

  Widget _buildBirdInfo({
    required BuildContext context,
    required String label,
    required String ringNumber,
    required IconData icon,
    required Color iconColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          label,
          fontSize: AppDimensions.fontSize12,
          textColor: AppColors.gray09,
          fontWeight: FontWeight.w600,
        ),
        const Gap(4),
        Row(
          children: [
            Icon(icon, size: 18, color: iconColor),
            const Gap(4),
            Flexible(
              child: AppTextWidget(
                ringNumber,
                fontSize: AppDimensions.fontSize16,
                fontWeight: FontWeight.w900,
                textColor: AppColors.black02,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon, Color color) {
    return Row(
      children: [
        AppContainerWidget(
          padding: const EdgeInsets.all(6),
          color: color.withValues(alpha: 0.1),
          borderRadius: 6,
          child: AppIconWidget(iconData: icon, size: 18, color: color),
        ),
        const Gap(10),
        AppTextWidget(
          title,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w900,
          textColor: AppColors.gray09,
        ),
      ],
    );
  }

  Widget _buildDataRow({
    required BuildContext context,
    required String label,
    required String value,
    IconData? icon,
    Color? iconColor,
    String? foster,
    bool isMajor = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            AppIconWidget(iconData: icon, size: 18, color: iconColor ?? AppColors.gray06),
            const Gap(10),
          ],
          AppTextWidget(
            '$label: ',
            fontSize: AppDimensions.fontSize14,
            fontWeight: isMajor ? FontWeight.w700 : FontWeight.w600,
            textColor: AppColors.gray09,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextWidget(
                  value,
                  fontSize: AppDimensions.fontSize14,
                  fontWeight: FontWeight.w900,
                  textColor: value == '-' ? AppColors.gray05 : AppColors.black02,
                ),
                if (foster != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: AppContainerWidget(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      color: Colors.orange.withValues(alpha: 0.15),
                      borderRadius: 6,
                      border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.forward_rounded, size: 12, color: Colors.orange.shade900),
                          const Gap(4),
                          AppTextWidget(
                            '${context.localization.foster}: $foster',
                            fontSize: 12,
                            textColor: Colors.orange.shade900,
                            fontWeight: FontWeight.w800,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYoungstersData(BuildContext context, Breeding breeding) {
    if (breeding.youngstersCount == 0 && breeding.youngster1 == null && breeding.youngster2 == null) {
      return AppTextWidget(
        '-',
        fontSize: AppDimensions.fontSize14,
        textColor: AppColors.gray04,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppTextWidget(
              '${context.localization.youngsters}: ',
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w600,
              textColor: AppColors.gray09,
            ),
            AppContainerWidget(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              color: Colors.green.withValues(alpha: 0.15),
              borderRadius: 12,
              border: Border.all(color: Colors.green.withValues(alpha: 0.2)),
              child: AppTextWidget(
                '${breeding.youngstersCount}',
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w900,
                textColor: Colors.green.shade900,
              ),
            ),
          ],
        ),
        const Gap(6),
        if (breeding.youngster1 != null) _buildYoungsterItem(context, breeding.youngster1!),
        if (breeding.youngster2 != null) _buildYoungsterItem(context, breeding.youngster2!),
      ],
    );
  }

  Widget _buildYoungsterItem(BuildContext context, Bird youngster) {
    final localeName = context.localization.localeName;
    final colorName = youngster.color?.name[localeName] ?? youngster.color?.name['en'] ?? '-';

    return Padding(
      padding: const EdgeInsets.only(
        left: 12,
        top: 8,
      ),
      child: AppContainerWidget(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
        color: AppColors.white05,
        borderRadius: AppDimensions.radius08,
        border: Border.all(
          color: AppColors.black01.withValues(alpha: 0.05),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.tag,
                        size: 16,
                        color: AppColors.onLight200,
                      ),
                      const Gap(8),
                      Flexible(
                        child: AppTextWidget(
                          youngster.ringNumber,
                          fontSize: AppDimensions.fontSize14,
                          fontWeight: FontWeight.w900,
                          textColor: AppColors.black02,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 16,
                        color: AppColors.onLight200,
                      ),
                      const Gap(8),
                      AppTextWidget(
                        youngster.hatchYear.toString(),
                        fontSize: AppDimensions.fontSize14,
                        textColor: AppColors.black02,
                        fontWeight: FontWeight.w800,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Gap(12),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        youngster.sex.toLowerCase() == 'cock' ? Icons.male : Icons.female,
                        size: 16,
                        color: youngster.sex.toLowerCase() == 'cock' ? AppColors.blue : AppColors.red03,
                      ),
                      const Gap(8),
                      AppTextWidget(
                        youngster.sex.isNotEmpty ? youngster.sex : '-',
                        fontSize: AppDimensions.fontSize12,
                        textColor: AppColors.onLight200,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.color_lens_outlined,
                        size: 16,
                        color: AppColors.onLight200,
                      ),
                      const Gap(8),
                      Flexible(
                        child: AppTextWidget(
                          colorName,
                          fontSize: AppDimensions.fontSize12,
                          textColor: AppColors.onLight200,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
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
