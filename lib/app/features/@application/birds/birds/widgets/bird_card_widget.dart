import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/bird_button_widget.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/bird_status_color_widget.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/bird_year_markings_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdCardWidget extends HookConsumerWidget {
  final int index;
  // final BirdViewModel viewModel;

  const BirdCardWidget({
    super.key,
    required this.index,
    // required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final bird = viewModel.bird;

    // final isImageNull = bird.primaryImage == null;

    final isExpandedState = useState<bool>(
      false,
    );

    return AppBorderedContainerWidget(
      onTap: () {
        isExpandedState.value = !isExpandedState.value;
      },
      child: Column(
        children: [
          /// List before expanded
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              Expanded(
                child: AppImageWidget(
                  // path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                  path: AppAssets.birdsBackground,
                  height: AppDimensions.height100,
                  fit: BoxFit.cover,
                  // fit: isImageNull ? BoxFit.contain : BoxFit.cover,
                ),
              ),

              /// Row content card
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      /// Name with color and type
                      BirdStatusColorWidget(
                        index: index,
                      ),

                      /// Name with markings and year
                      BirdYearMarkingsWidget(
                        index: index,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

          /// Button edit and delete
          if (isExpandedState.value) BirdButtonWidget(),
        ],
      ),
    );
  }
}
