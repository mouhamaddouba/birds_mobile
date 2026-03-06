import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:go_router/go_router.dart';

import '../providers/pedigree_details_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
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
      return Center(child: AppTextWidget(context.localization.noDataFound));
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppTextWidget(
                context.localization.lineageTree, // To be added to l10n
                fontSize: AppDimensions.fontSize18,
                fontWeight: FontWeight.w600,
              ),
              // Generations Dropdown
              SizedBox(
                width: 140,
                height: 40,
                child: AppDropDownWidget<int>(
                  value: state.generations,
                  items: const [2, 3, 4, 5, 6, 7],
                  selectedItem: Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.marginOrPadding12),
                    decoration: BoxDecoration(
                      border: Border.all(color: context.theme.dividerColor.withValues(alpha: 0.2)),
                      borderRadius: BorderRadius.circular(AppDimensions.radius08),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTextWidget(
                          '${state.generations} ${context.localization.generations}',
                          fontSize: AppDimensions.fontSize14,
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: 16,
                          color: context.theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ],
                    ),
                  ),
                  builder: (context, index) {
                    final item = [2, 3, 4, 5, 6, 7][index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.marginOrPadding12,
                        vertical: AppDimensions.marginOrPadding10,
                      ),
                      child: AppTextWidget(
                        '$item ${context.localization.generations}',
                        fontSize: AppDimensions.fontSize14,
                        textColor: state.generations == item ? context.theme.colorScheme.primary : AppColors.onLight200,
                      ),
                    );
                  },
                  onChanged: (value) {
                    if (value != null && value != state.generations) {
                      ref
                          .read(
                        pedigreeDetailsControllerProvider(birdId).notifier,
                      )
                          .updateGenerations(
                        value,
                        onFailure: (message, dialogTypeEnum) async {
                          await context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                            onOk: () {
                              context.pop();
                            },
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
          const Gap(AppDimensions.marginOrPadding16),

          // The Tree
          PedigreeTreeWidget(rootNode: state.pedigreeData!.data),
        ],
      ),
    );
  }
}
