import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_back_widget.dart';
import '../../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertAppBarView extends ConsumerWidget {
  const DiseaseUpsertAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final clearEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.clearEditingMode,
      ),
    );

    final isLoading = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return SizedBox.shrink();
    }

    final isEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    return Row(
      children: [
        // Back widget
        const AppBackWidget(),

        // Space
        const SizedBox(
          width: AppDimensions.width16,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.diseaseInfo,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),

        if (!clearEditingMode)
          AppIconWidget(
            iconData: isEditingMode ? Icons.edit_off_rounded : Icons.edit,
            color: context.theme.colorScheme.primary,
            onTap: () {
              final controller = ref.read(
                diseaseUpsertControllerProvider.notifier,
              );

              controller.toggleIsEditingMode();
            },
          )
      ],
    );
  }
}
