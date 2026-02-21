import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import '../../providers/breeding_list_controller_provider.dart';

class BreedingListStatsView extends ConsumerWidget {
  const BreedingListStatsView({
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

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _buildStatCardWidget(
              context: context,
              label: context.localization.totalPairs,
              value: state.totalPairs.toString(),
              color: context.theme.primaryColor,
            ),
          ),
          const Gap(AppDimensions.marginOrPadding12),
          Expanded(
            child: _buildStatCardWidget(
              context: context,
              label: context.localization.totalYoungsters,
              value: state.totalYoungsters.toString(),
              color: Colors.orange,
            ),
          ),
          const Gap(AppDimensions.marginOrPadding12),
          Expanded(
            child: _buildStatCardWidget(
              context: context,
              label: context.localization.avgYoungstersPerPairLong,
              value: state.avgYoungstersPerPair.toStringAsFixed(2),
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCardWidget({
    required BuildContext context,
    required String label,
    required String value,
    required Color color,
  }) {
    return AppContainerWidget(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      borderRadius: AppDimensions.radius12,
      color: AppColors.white01,
      shadowBottom: true,
      shadowEnd: true,
      shadowColor: AppColors.black01.applyOpacity(value: 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppTextWidget(
            label,
            fontSize: AppDimensions.fontSize12,
            fontWeight: FontWeight.w500,
            textColor: AppColors.black05,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          const Gap(AppDimensions.marginOrPadding08),
          AppTextWidget(
            value,
            fontSize: AppDimensions.fontSize24,
            fontWeight: FontWeight.w700,
            textColor: color,
          ),
        ],
      ),
    );
  }
}
