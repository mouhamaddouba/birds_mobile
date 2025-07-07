import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/features/models/branch.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class BranchDropDownWidget extends HookConsumerWidget {
  final Branch? branch;
  final void Function(
    Branch? branch,
  ) onChange;

  const BranchDropDownWidget({
    super.key,
    required this.branch,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemState = useState<Branch?>(
      branch,
    );

    useEffect(
      () {
        if (branch?.id != itemState.value?.id) {
          itemState.value = branch;
        }

        return null;
      },
      [
        branch,
      ],
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.branches,
      ),
    );

    return AppLabelValueWidget(
      label: ''.hardcoded,
      valueWidget: AppDropDownWidget<Branch>(
        value: branch,
        items: items,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            items[index].name,
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          itemState.value?.name ?? '',
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
          ),
        ),
        onChanged: (
          Branch? value,
        ) {
          itemState.value = value;

          onChange.call(
            value,
          );
        },
      ),
    );
  }
}
