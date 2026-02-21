import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertBoxView extends ConsumerWidget {
  const BreedingUpsertBoxView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final boxes = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.boxes,
      ),
    );
    final boxNumber = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.boxNumber,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    return AppLabelValueWidget(
      label: localization.boxNumber,
      valueWidget: AppDropDownWidget<int>(
        items: boxes,
        value: boxNumber.isNotEmpty ? int.tryParse(boxNumber) : null,
        selectedItem: _buildSelectedItemWidget(
          context: context,
          text: boxNumber.isNotEmpty ? boxNumber : localization.select,
        ),
        builder: (
          context,
          index,
        ) =>
            _buildDropdownItemWidget(
          context: context,
          text: boxes[index].toString(),
        ),
        onChanged: (val) {
          if (val != null) {
            final current = ref.read(breedingUpsertControllerProvider).breeding;
            controller.updateBreeding(
              current.copyWith(
                boxNumber: val.toString(),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildSelectedItemWidget({
    required BuildContext context,
    required String text,
  }) {
    return AppContainerWidget(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding08,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: context.theme.dividerColor),
        borderRadius: BorderRadius.circular(AppDimensions.radius08),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: AppTextWidget(text)),
          const AppIconWidget(iconData: Icons.arrow_drop_down),
        ],
      ),
    );
  }

  Widget _buildDropdownItemWidget({
    required BuildContext context,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
      child: AppTextWidget(text),
    );
  }
}
