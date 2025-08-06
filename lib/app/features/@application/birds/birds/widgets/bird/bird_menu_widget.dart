import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../../global_widgets/app_text_widget.dart';
import '../../providers/birds_controller_provider.dart';

class BirdMenuWidget extends ConsumerWidget {
  final int index;

  const BirdMenuWidget({
    super.key,
    required this.index,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      birdsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final bird = viewModel.bird;

    return Material(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      color: context.theme.colorScheme.surface,
      child: SizedBox(
        height: AppDimensions.height30,
        width: AppDimensions.width30,
        child: PopupMenuButton<String>(
          color: context.theme.colorScheme.surface,
          icon: AppIconWidget(
            iconData: Icons.more_vert,
            color: context.theme.colorScheme.primary,
          ),
          onSelected: (
            String value,
          ) {},
          itemBuilder: (
            BuildContext context,
          ) {
            return [
              // Vaccines
              PopupMenuItem(
                onTap: () async {
                  await context.birdsToVaccines(
                    bird: bird,
                  );
                },
                child: AppTextWidget(
                  context.localization.vaccines,
                  textColor: context.theme.textTheme.titleMedium!.color,
                  fontSize: AppDimensions.fontSize14,
                ),
              ),

              // Preventions
              PopupMenuItem(
                onTap: () async {
                  await context.birdsToPreventions(
                    bird: bird,
                  );
                },
                child: AppTextWidget(
                  context.localization.preventions,
                  textColor: context.theme.textTheme.titleMedium!.color,
                  fontSize: AppDimensions.fontSize14,
                ),
              ),

              // Daily tests
              PopupMenuItem(
                onTap: () async {
                  await context.birdsToDiseases(
                    bird: bird,
                  );
                },
                child: AppTextWidget(
                  context.localization.diseases,
                  textColor: context.theme.textTheme.titleMedium!.color,
                  fontSize: AppDimensions.fontSize14,
                ),
              ),
            ];
          },
        ),
      ),
    );
  }
}
