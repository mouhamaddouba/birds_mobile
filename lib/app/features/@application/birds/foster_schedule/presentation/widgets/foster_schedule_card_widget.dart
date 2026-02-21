import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:gap/gap.dart';

import 'package:birds_mobile/app/features/@application/birds/foster_schedule/data/models/foster_schedule_response.dart';
import '../../core/enum/foster_schedule_status_enum.dart';
import '../../providers/foster_schedule_status_translation_provider.dart';
import 'dialogs/manage_egg_dates_dialog.dart';

class FosterScheduleCardWidget extends ConsumerWidget {
  final FosterScheduleItem item;

  const FosterScheduleCardWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bird = item.bird;
    final hasEggDates = item.mostRecentLaidEgg != null;
    final lastEggDateStr = item.mostRecentLaidEgg;
    final daysAgo = item.daysAgo;

    final statusEnum = FosterScheduleStatusEnum.fromKey(item.status);
    final statusText = ref.watch(fosterScheduleStatusTranslationProvider(statusEnum.key));

    // Determine status UI
    String status = statusText.isNotEmpty ? statusText : (item.status ?? '-');
    Color statusColor = statusEnum.textColor;
    Color statusBgColor = statusEnum.color.applyOpacity(value: 0.1);

    // Optional fallback logic for unmapped API strings
    if (statusEnum == FosterScheduleStatusEnum.none && item.status != null) {
      if (item.status == 'active' || item.status == 'incubating') {
        statusColor = context.theme.primaryColor;
        statusBgColor = context.theme.primaryColor.applyOpacity(value: 0.1);
      }
    } else if (statusEnum == FosterScheduleStatusEnum.none && !hasEggDates) {
      status = context.localization.noData;
      statusColor = AppColors.gray09;
      statusBgColor = Colors.transparent;
    }

    return AppContainerWidget(
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
      borderRadius: AppDimensions.radius12,
      shadowBottom: true,
      shadowEnd: true,
      shadowColor: AppColors.black01.applyOpacity(value: 0.08),
      shadowBlurRadius: 4,
      shadowSpreadRadius: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Foster Bird + Box number
          Row(
            children: [
              AppContainerWidget(
                padding: const EdgeInsets.all(AppDimensions.marginOrPadding04),
                borderRadius: AppDimensions.radius100, // circle
                color: context.theme.primaryColor.applyOpacity(value: 0.1),
                child: AppIconWidget(
                  iconData: Icons.home,
                  color: context.theme.primaryColor,
                  size: 20,
                ),
              ),
              const Gap(AppDimensions.marginOrPadding08),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextWidget(
                      bird.cageNumber != null ? 'Cage ${bird.cageNumber}' : bird.ringNumber,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w700,
                    ),
                    AppTextWidget(
                      context.localization.fosterBirds,
                      fontSize: AppDimensions.fontSize12,
                      textColor: AppColors.gray09,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: AppDimensions.marginOrPadding24),

          // Bottom section: Egg Date Info
          Row(
            children: [
              // Last Egg Date + Edit
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    AppContainerWidget(
                      color: Colors.transparent,
                      border: Border.all(color: context.theme.primaryColor),
                      borderRadius: AppDimensions.radius08,
                      child: AppRippleWidget(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => ManageEggDatesDialog(bird: bird),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(AppDimensions.marginOrPadding04),
                          child: Icon(
                            hasEggDates ? Icons.edit : Icons.add,
                            size: 16,
                            color: context.theme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const Gap(AppDimensions.marginOrPadding08),
                    Flexible(
                      child: AppTextWidget(
                        lastEggDateStr ?? context.localization.noData,
                        fontSize: AppDimensions.fontSize14,
                        fontWeight: FontWeight.w500,
                        textColor: hasEggDates ? AppColors.black01 : AppColors.gray09,
                      ),
                    ),
                  ],
                ),
              ),

              // Days Ago
              Expanded(
                flex: 1,
                child: AppTextWidget(
                  daysAgo != null ? '$daysAgo ${context.localization.daysAgo}' : '-',
                  fontSize: AppDimensions.fontSize14,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
              ),

              // Status
              Expanded(
                flex: 1,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppTextWidget(
                    status,
                    fontSize: AppDimensions.fontSize12,
                    textColor: statusColor,
                    backgroundColor: statusBgColor,
                    withBackground: statusBgColor != Colors.transparent,
                    isChip: statusBgColor != Colors.transparent,
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
