import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertSeasonView extends ConsumerWidget {
  const BreedingUpsertSeasonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final seasons = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.seasons,
      ),
    );
    final breedingSeason = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.breedingSeason,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    return AppLabelValueWidget(
      label: localization.breedingSeason,
      valueWidget: AppDropDownWidget<int>(
        items: seasons,
        value: breedingSeason != 0 ? breedingSeason : null,
        selectedItem: _buildSelectedItemWidget(
          context: context,
          text: breedingSeason != 0 ? breedingSeason.toString() : localization.select,
        ),
        builder: (
          context,
          index,
        ) =>
            _buildDropdownItemWidget(
          context: context,
          text: seasons[index].toString(),
        ),
        onChanged: (val) {
          if (val != null) {
            controller.getInitialData(
              year: val,
              onFailure: (message, type) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: type,
                  onOk: () {
                    context.pop();
                  },
                );
              },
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
