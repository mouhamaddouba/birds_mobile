import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/views/birds_list_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/app_dimensions.dart';
import '../../../../global_widgets/app_list_tile_widget.dart';

class BirdsContent extends ConsumerWidget {
  const BirdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final showBirds = ref.watch(
      birdsControllerProvider.select(
        (value) => value.showBirds,
      ),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (
        bool didPop,
        dynamic result,
      ) {
        if (!didPop) {
          final canPop = ref
              .read(
                birdsControllerProvider.notifier,
              )
              .back();

          if (canPop) {
            context.pop();
          }
        }
      },
      child: showBirds
          ? BirdsListView()
          : Padding(
              padding: const EdgeInsetsDirectional.only(
                bottom: AppDimensions.marginOrPadding10,
                start: AppDimensions.marginOrPadding16,
                end: AppDimensions.marginOrPadding16,
              ),
              child: Column(
                children: [
                  AppListTileWidget(
                    title: context.localization.theBirds,
                    onTap: () {
                      final controller = ref.read(
                        birdsControllerProvider.notifier,
                      );
                      controller.showBirds(
                        onFailure: (
                          message,
                          dialogTypeEnum,
                        ) async {
                          context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                          );
                        },
                      );
                    },
                  ),

                  // Space
                  Gap(
                    AppDimensions.marginOrPadding10,
                  ),

                  AppListTileWidget(
                    title: context.localization.fosterBirds,
                    onTap: () {
                      final controller = ref.read(
                        birdsControllerProvider.notifier,
                      );
                      controller.showFoster(
                        onFailure: (
                          message,
                          dialogTypeEnum,
                        ) async {
                          context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
