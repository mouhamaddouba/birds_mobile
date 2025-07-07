import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/repo_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../models/repo.dart';
import '../../../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import '../../providers/cart_controller_provider.dart';

class CartRepoView extends ConsumerWidget {
  const CartRepoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final repoId = ref.watch(
      cartControllerProvider.select(
        (value) => value.repoId,
      ),
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.repos,
      ),
    );

    final repo = items.firstWhereOrNull(
      (element) => element.id == repoId,
    );

    return AppLabelValueWidget(
      label: 'نقل لمستودع'.hardcoded,
      // isRequired: true,
      valueWidget: Row(
        children: [
          // Image
          AppImageWidget(
            path: AppAssets.repo,
            width: AppDimensions.width40,
            height: AppDimensions.height40,
            fit: BoxFit.contain,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // DropDown
          Expanded(
            child: RepoDropDownWidget(
              repo: repo,
              onChange: (
                Repo? repo,
              ) {
                final state = ref.read(
                  cartControllerProvider,
                );
            
                final newState = state.copyWith(
                  repoId: repo?.id,
                  clearBranchId: true,
                );
            
                final controller = ref.read(
                  cartControllerProvider.notifier,
                );
                controller.updateState(
                  newState: newState,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
