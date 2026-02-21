import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/features/@application/birds/colors_sheet/widgets/choose_colors_widget.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/providers/pedigree_list_controller_provider.dart';

class PedigreeColorView extends HookConsumerWidget {
  final bool showLabel;

  const PedigreeColorView({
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
      pedigreeListControllerProvider.select(
        (value) => value.colorId,
      ),
    );

    final isLoading = ref.watch(
      pedigreeListControllerProvider.select(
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
            pedigreeListControllerProvider.notifier,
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
