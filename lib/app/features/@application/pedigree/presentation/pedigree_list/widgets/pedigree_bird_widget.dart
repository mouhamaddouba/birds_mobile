import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/global_widgets/app_bordered_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:go_router/go_router.dart';

import '../providers/pedigree_list_controller_provider.dart';

class PedigreeBirdWidget extends ConsumerWidget {
  final int index;

  const PedigreeBirdWidget({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pedigreeListControllerProvider);
    final viewModel = state.viewModels[index];
    final bird = viewModel.bird;
    final locale = context.localization.localeName;

    return AppBorderedContainerWidget(
      padding: EdgeInsetsDirectional.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bird Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radius08),
                  child: AppImageWidget(
                    path: bird.primaryImage?.imagePath.toUrl ?? AppAssets.logo,
                    height: AppDimensions.height80,
                    width: AppDimensions.width80,
                    fit: bird.primaryImage == null ? BoxFit.contain : BoxFit.cover,
                  ),
                ),
                const Gap(AppDimensions.marginOrPadding12),

                // Bird Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        bird.ringNumber.isNotEmpty ? bird.ringNumber : AppConstants.dashToken,
                        textColor: AppColors.black07,
                        fontSize: AppDimensions.fontSize18,
                        fontWeight: FontWeight.w700,
                      ),
                      const Gap(AppDimensions.marginOrPadding04),
                      AppLabelValueWidget(
                        label: '${context.localization.hatchYear}: ',
                        value: bird.hatchYear.toString(),
                        isVertical: false,
                        isSpaceBetween: false,
                      ),
                      AppLabelValueWidget(
                        label: '${context.localization.sex}: ',
                        value: (bird.sex.toLowerCase().contains('m') || bird.sex.toLowerCase() == 'cock')
                            ? context.localization.cock
                            : context.localization.hen,
                        isVertical: false,
                        isSpaceBetween: false,
                      ),
                      AppLabelValueWidget(
                        label: '${context.localization.color}: ',
                        value: bird.color?.name[locale] ?? bird.color?.name.values.firstOrNull ?? '',
                        isVertical: false,
                        isSpaceBetween: false,
                      ),
                      if (bird.cageNumber != null)
                        AppLabelValueWidget(
                          label: '${context.localization.cage}: ',
                          value: bird.cageNumber.toString(),
                          isVertical: false,
                          isSpaceBetween: false,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Show Tree Button
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding12,
              vertical: AppDimensions.marginOrPadding08,
            ),
            child: AppButtonWidget(
              text: context.localization.viewPedigreeTree,
              icon: const Icon(Icons.account_tree, color: Colors.white, size: AppDimensions.iconSize20),
              onPressed: () {
                context.pushNamed(
                  AppRouterEnum.pedigreeDetails.name,
                  extra: {
                    AppRouterKeys.id: bird.id,
                  },
                );
              },
            ),
          ),
          const Gap(AppDimensions.marginOrPadding08),
        ],
      ),
    );
  }
}
