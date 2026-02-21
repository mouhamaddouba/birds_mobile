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
import 'package:birds_mobile/app/features/@application/birds/core/enum/breeding_status_enum.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/breeding_status_translation_provider.dart';

class BreedingUpsertPairStatusView extends ConsumerWidget {
  const BreedingUpsertPairStatusView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final pairStatus = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.pairStatus,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    return AppLabelValueWidget(
      label: localization.pairStatus,
      valueWidget: AppDropDownWidget<BreedingStatusEnum>(
        items: BreedingStatusEnum.types,
        value: BreedingStatusEnum.fromKey(pairStatus),
        selectedItem: _buildSelectedItemWidget(
          context: context,
          status: BreedingStatusEnum.fromKey(pairStatus),
          text: pairStatus.isNotEmpty
              ? ref.read(
                  breedingStatusTranslationProvider(
                    pairStatus,
                  ),
                )
              : localization.select,
        ),
        builder: (
          context,
          index,
        ) =>
            _buildDropdownItemWidget(
          context: context,
          text: ref.read(
            breedingStatusTranslationProvider(
              BreedingStatusEnum.types[index].key,
            ),
          ),
        ),
        onChanged: (val) {
          if (val != null) {
            final current = ref.read(breedingUpsertControllerProvider).breeding;
            controller.updateBreeding(
              current.copyWith(
                pairStatus: val.key,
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
    required BreedingStatusEnum status,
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
          Expanded(
            child: status != BreedingStatusEnum.none
                ? Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppTextWidget(
                      text,
                      textColor: status.textColor,
                      backgroundColor: status.color,
                      withBackground: true,
                      isChip: true,
                    ),
                  )
                : AppTextWidget(text),
          ),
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
