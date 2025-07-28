import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/color_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdsColorView extends ConsumerWidget {
  const BirdsColorView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppLabelValueWidget(
      label: context.localization.chooseAColor,
      valueWidget: ColorDropDownWidget(
        color: null,
        onChange: (
          ColorModel? color,
        ) {
          final state = ref.read(
            birdsControllerProvider,
          );

          final newState = state.copyWith(
            colorId: color?.id,
          );

          final controller = ref.read(
            birdsControllerProvider.notifier,
          );
          controller.updateState(
            newState: newState,
          );
          // controller.getAll(
          //   onFailure: (
          //     String message,
          //     DialogTypeEnum dialogTypeEnum,
          //   ) async {
          //     await context.showAlertDialog(
          //       message: message,
          //     );
          //   },
          // );
        },
      ),
    );
  }
}
