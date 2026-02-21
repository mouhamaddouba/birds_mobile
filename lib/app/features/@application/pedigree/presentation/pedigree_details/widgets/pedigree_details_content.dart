import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/pedigree_details_controller_provider.dart';
import 'pedigree_tree_widget.dart';

class PedigreeDetailsContent extends ConsumerWidget {
  final int birdId;

  const PedigreeDetailsContent({
    super.key,
    required this.birdId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pedigreeDetailsControllerProvider(birdId));

    if (state.isLoading && state.pedigreeData == null) {
      return const Center(child: AppProgressWidget());
    }

    if (state.pedigreeData == null) {
      return const Center(child: AppTextWidget('No data found'));
    }

    final bird = state.pedigreeData!.bird;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bird Info Card (compact)
          Card(
            elevation: 0,
            color: context.theme.primaryColor.withValues(alpha: 0.1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radius12)),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextWidget(
                          bird.ringNumber,
                          fontSize: AppDimensions.fontSize20,
                          fontWeight: FontWeight.w700,
                          textColor: context.theme.primaryColor,
                        ),
                        AppTextWidget(
                          '${context.localization.hatchYear}: ${bird.hatchYear}',
                          fontSize: AppDimensions.fontSize14,
                          textColor: context.theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ],
                    ),
                  ),
                  // Could add more info here
                ],
              ),
            ),
          ),

          const Gap(AppDimensions.marginOrPadding24),

          // Tree Header
          AppTextWidget(
            context.localization.lineageTree, // To be added to l10n
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w600,
          ),
          const Gap(AppDimensions.marginOrPadding16),

          // The Tree
          PedigreeTreeWidget(rootNode: state.pedigreeData!.data),
        ],
      ),
    );
  }
}
