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
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:collection/collection.dart';

class BreedingUpsertCockBirdView extends ConsumerWidget {
  const BreedingUpsertCockBirdView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final cockBirds = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.cockBirds,
      ),
    );
    final cockBirdId = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.cockBirdId,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    final selectedBird = cockBirds.firstWhereOrNull(
          (e) => e.id == cockBirdId,
        ) ??
        ref.read(breedingUpsertControllerProvider).breeding.cockBird;

    return AppLabelValueWidget(
      label: localization.cockBird,
      valueWidget: AppDropDownWidget<Bird>(
        items: cockBirds,
        value: selectedBird,
        selectedItem: _buildSelectedItemWidget(
          context: context,
          text: selectedBird != null
              ? (selectedBird.ringNumber.isNotEmpty
                  ? '${selectedBird.ringNumber} (${selectedBird.hatchYear})'
                  : '${selectedBird.id.toString()} (${selectedBird.hatchYear})')
              : localization.select,
        ),
        builder: (
          context,
          index,
        ) =>
            _buildDropdownItemWidget(
          context: context,
          text: cockBirds[index].ringNumber.isNotEmpty
              ? '${cockBirds[index].ringNumber} (${cockBirds[index].hatchYear})'
              : '${cockBirds[index].id.toString()} (${cockBirds[index].hatchYear})',
        ),
        onChanged: (val) {
          controller.updateCockBird(
            bird: val,
          );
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
