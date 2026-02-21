import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import '../../providers/breeding_list_controller_provider.dart';

class BestPairsWidget extends ConsumerWidget {
  const BestPairsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(breedingListControllerProvider);

    if (state.bestPairs.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextWidget(
          context.localization.bestPairs,
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w700,
          textColor: context.theme.colorScheme.primary,
        ),
        const Gap(AppDimensions.marginOrPadding12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: state.bestPairs.asMap().entries.map((entry) {
            final index = entry.key + 1;
            final pair = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.marginOrPadding12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextWidget(
                    '• ',
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w700,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: AppDimensions.fontSize14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black01, // Default color
                              fontFamily: 'Inter', // Assuming Inter is the font
                            ),
                            children: [
                              TextSpan(
                                text: '$index ',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: '• ${pair.maleRingNumber} × ${pair.femaleRingNumber} ',
                              ),
                              TextSpan(
                                text: '${pair.youngstersCount} ${context.localization.youngsters}',
                                style: TextStyle(
                                  color: context.theme.colorScheme.primary, // Using primary color for emphasis if needed, or keeping black
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(AppDimensions.marginOrPadding04),
                        AppTextWidget(
                          context.localization.bredTimes(pair.bredTimes),
                          fontSize: AppDimensions.fontSize12,
                          textColor: AppColors.black05,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
