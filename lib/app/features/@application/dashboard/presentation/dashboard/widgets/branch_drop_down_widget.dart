import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class MarkingDropDownWidget extends HookConsumerWidget {
  final MarkingModel? marking;
  final void Function(
    MarkingModel? marking,
  ) onChange;

  const MarkingDropDownWidget({
    super.key,
    required this.marking,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemState = useState<MarkingModel?>(
      marking,
    );

    useEffect(
      () {
        if (marking?.id != itemState.value?.id) {
          itemState.value = marking;
        }

        return null;
      },
      [
        marking,
      ],
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.marking,
      ),
    );

    return AppLabelValueWidget(
      label: ''.hardcoded,
      valueWidget: AppDropDownWidget<MarkingModel>(
        value: marking,
        items: items,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            items[index].name['ar'] ?? '',
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          itemState.value?.name['ar'] ?? '',
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
          ),
        ),
        onChanged: (
          MarkingModel? value,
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
