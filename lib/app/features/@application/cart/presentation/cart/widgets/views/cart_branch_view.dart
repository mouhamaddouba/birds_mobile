import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/branch_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../core/values/constants/app_assets.dart';
import '../../../../../dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import '../../providers/cart_controller_provider.dart';

class CartBranchView extends ConsumerWidget {
  const CartBranchView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final branchId = ref.watch(
      cartControllerProvider.select(
        (value) => value.markingId,
      ),
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.marking,
      ),
    );

    final branch = items.firstWhereOrNull(
      (element) => element.id == branchId,
    );

    return AppLabelValueWidget(
      label: 'نقل لفرع'.hardcoded,
      // isRequired: true,
      valueWidget: Row(
        children: [
          // Image
          AppImageWidget(
            path: AppAssets.branch,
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
            child: MarkingDropDownWidget(
              marking: branch,
              onChange: (
                MarkingModel? marking,
              ) {
                final state = ref.read(
                  cartControllerProvider,
                );

                final newState = state.copyWith(
                  markingId: marking?.id,
                  clearRepoId: true,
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
