import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import '../../../providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertYoungstersTableView extends ConsumerWidget {
  const BreedingUpsertYoungstersTableView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breeding = ref.watch(breedingUpsertControllerProvider.select((value) => value.breeding));

    final youngster1 = breeding.youngster1;
    final youngster2 = breeding.youngster2;

    if (youngster1 == null && youngster2 == null) {
      return const SizedBox.shrink();
    }

    final youngsters = [if (youngster1 != null) youngster1, if (youngster2 != null) youngster2];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(AppDimensions.marginOrPadding20),
        AppTextWidget(
          context.localization.youngsters,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.bold,
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        const Gap(AppDimensions.marginOrPadding12),
        Column(
          children: youngsters.map((youngster) {
            final localeName = context.localization.localeName;
            final colorName = youngster.color?.name[localeName] ?? youngster.color?.name['en'] ?? '-';

            return _buildYoungsterCard(
              context,
              number: youngster.ringNumber.isNotEmpty ? youngster.ringNumber : youngster.id.toString(),
              hatchYear: youngster.hatchYear.toString(),
              sex: youngster.sex.isNotEmpty ? youngster.sex : '-',
              color: colorName,
              onViewPressed: () {
                context.birdsToUpsertBird(
                  id: youngster.id,
                  isFoster: false,
                );
              },
            ).addPadding(
              bottom: AppDimensions.marginOrPadding12,
            );
          }).toList(),
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }

  Widget _buildYoungsterCard(
    BuildContext context, {
    required String number,
    required String hatchYear,
    required String sex,
    required String color,
    required VoidCallback onViewPressed,
  }) {
    return AppContainerWidget(
      borderRadius: AppDimensions.radius16,
      border: Border.all(
        color: context.theme.dividerColor.withValues(alpha: 0.1),
      ),
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
      color: context.theme.cardColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.marginOrPadding08),
                decoration: BoxDecoration(
                  color: context.theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
                child: Icon(
                  Icons.child_care_rounded,
                  color: context.theme.colorScheme.primary,
                  size: 20,
                ),
              ),
              const Gap(AppDimensions.marginOrPadding12),
              Expanded(
                child: AppTextWidget(
                  '${context.localization.birdNumber}: $number',
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontSize16,
                ),
              ),
              AppButtonWidget(
                text: context.localization.view,
                icon: AppIconWidget(
                  iconData: Icons.remove_red_eye,
                  color: context.theme.colorScheme.primary,
                  size: 18.0,
                ),
                onPressed: onViewPressed,
                isBordered: true,
                height: 32.0,
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding12,
                ),
                textColor: context.theme.colorScheme.primary,
                borderColor: context.theme.colorScheme.primary.withValues(alpha: 0.3),
              ),
            ],
          ),
          const Gap(AppDimensions.marginOrPadding16),
          _buildInfoRow(
            context,
            context.localization.hatchYear,
            hatchYear,
            icon: Icons.calendar_today_rounded,
          ),
          const Gap(AppDimensions.marginOrPadding12),
          _buildInfoRow(
            context,
            context.localization.sex,
            sex,
            icon: Icons.gesture_rounded,
          ),
          const Gap(AppDimensions.marginOrPadding12),
          _buildInfoRow(
            context,
            context.localization.color,
            color,
            icon: Icons.color_lens_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding10,
      ),
      decoration: BoxDecoration(
        color: AppColors.gray05.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 18.0,
              color: AppColors.onLight200,
            ),
            const Gap(AppDimensions.marginOrPadding12),
          ],
          Expanded(
            flex: 2,
            child: AppTextWidget(
              label,
              textColor: AppColors.onLight200,
              fontSize: AppDimensions.fontSize14,
            ),
          ),
          Expanded(
            flex: 3,
            child: AppTextWidget(
              value,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.end,
              fontSize: AppDimensions.fontSize14,
            ),
          ),
        ],
      ),
    );
  }
}
