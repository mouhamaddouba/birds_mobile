import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../colors_sheet/widgets/choose_colors_widget.dart';

class BirdsColorView extends HookConsumerWidget {
  const BirdsColorView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      birdsControllerProvider,
    );

    final colors = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.colors,
      ),
    );

    final selectedColor = state.colorId == null
        ? null
        : colors.firstWhere(
            (element) => element.id == state.colorId,
            orElse: () => colors.isNotEmpty ? colors.first : ColorModel.defaultObj(),
          );

    final colorState = useState(
      selectedColor == null || state.colorId == null ? null : [selectedColor],
    );

    return AppLabelValueWidget(
      label: context.localization.color,
      valueWidget: ChooseColorsWidget(
        isEnabled: true,
        colors: colorState.value,
        title: context.localization.chooseAColor,
        isSingleSelectionMode: true,
        onChanged: (
          colors,
        ) {
          colorState.value = colors;

          final controller = ref.read(
            birdsControllerProvider.notifier,
          );

          controller.updateFilter(
            colorId: colors?.firstOrNull?.id,
            onFailure: (
              message,
              dialogTypeEnum,
            ) async {
              await context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
              );
            },
          );
        },
      ),
    );
  }
}
