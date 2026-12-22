import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import '../../../core/enum/health_status_enum.dart';
import '../../providers/bird_upsert_controller_provider.dart';
import '../../providers/bird_upsert_health_status_enum_translation_provider.dart';

class BirdUpsertHealthStatusView extends HookConsumerWidget {
  const BirdUpsertHealthStatusView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bird = ref.read(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    final healthStatusState = useState<HealthStatusEnum>(
      HealthStatusEnum.fromKey(
        bird.status,
      ),
    );

    useEffect(() {
      healthStatusState.value = HealthStatusEnum.fromKey(bird.status);
      return null;
    }, [bird.status]);

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    // Health status label and widget
    return AppLabelValueWidget(
      label: context.localization.status,
      valueWidget: AppDropDownWidget<HealthStatusEnum>(
        value: healthStatusState.value,
        items: HealthStatusEnum.types,
        isEnabled: isEditingMode,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            ref.watch(
              birdUpsertHealthStatusTranslationProvider(
                HealthStatusEnum.values[index].key,
              ),
            ),
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          ref.watch(
            birdUpsertHealthStatusTranslationProvider(
              HealthStatusEnum.fromKey(
                healthStatusState.value.key,
              ).key,
            ),
          ),
          textColor: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
            color: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
          ),
        ),
        onChanged: (
          HealthStatusEnum? value,
        ) {
          healthStatusState.value = value!;

          final currentBird = ref
              .read(
                birdUpsertControllerProvider,
              )
              .bird;

          final controller = ref.read(
            birdUpsertControllerProvider.notifier,
          );

          controller.updateBird(
            value: currentBird.copyWith(
              status: value.key,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
