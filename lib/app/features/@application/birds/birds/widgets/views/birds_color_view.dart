import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../colors_sheet/widgets/choose_colors_widget.dart';

class BirdsColorView extends HookConsumerWidget {
  final bool showLabel;

  const BirdsColorView({
    super.key,
    this.showLabel = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final colors = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.colors,
      ),
    );

    final colorId = ref.watch(
      birdsControllerProvider.select(
        (value) => value.colorId,
      ),
    );

    final isLoading = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final selectedColor = colors.firstWhereOrNull(
      (element) => element.id == colorId,
    );

    return AppLabelValueWidget(
      label: showLabel ? context.localization.color : '',
      valueWidget: ChooseColorsWidget(
        key: ValueKey(
          colorId,
        ),
        isEnabled: !isLoading,
        colors: selectedColor == null
            ? null
            : [
                selectedColor,
              ],
        title: context.localization.chooseAColor,
        isSingleSelectionMode: true,
        onChanged: (
          colors,
        ) {
          final controller = ref.read(
            birdsControllerProvider.notifier,
          );
          controller.updateFilter(
            colorId: colors?.firstOrNull?.id,
            clearColorId: colors?.firstOrNull?.id == null,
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
