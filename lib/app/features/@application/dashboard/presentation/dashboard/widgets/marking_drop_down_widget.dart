import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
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
import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../core/storage/app_storage.dart';
import '../../../../../../core/storage/app_storage_provider.dart';
import '../../../../birds/birds/models/bird.dart';
import '../../../../birds/birds_upsert/providers/bird_upsert_controller_provider.dart';

class MarkingDropDownWidget extends HookConsumerWidget {
  final Marking? marking;
  final void Function(
    Marking? marking,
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
    var bird = ref
        .read(
          birdUpsertControllerProvider,
        )
        .bird;

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.marking,
      ),
    );

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final id = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.id,
      ),
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    final markingSelect = Marking.fromKey(
      items,
      bird.markings
          .map(
            (e) => e.id,
          )
          .toList(),
    );

    final itemState = useState<Marking?>(null);

    if (id != null && isEditingMode == false) {
      var marking = markingSelect
          .map(
            (e) => e.name[locale],
          )
          .join(
            ',',
          );

      return Container(
        width: context.width,
        height: AppDimensions.height50,
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: AppDimensions.marginOrPadding10,
        ),
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surface,
          borderRadius: BorderRadius.all(
            Radius.circular(
              AppDimensions.radius08,
            ),
          ),
        ),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            marking,
            textAlign: TextAlign.start,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          ),
        ),
      );
    }

    return AppDropDownWidget<Marking>(
      value: itemState.value,
      isEnabled: isEditingMode,
      items: items,
      builder: (
        BuildContext context,
        int index,
      ) {
        return AppTextWidget(
          items[index].name[locale] ?? '',
          withBackground: true,
          backgroundVerticalPadding: AppDimensions.marginOrPadding10,
        );
      },
      selectedItem: AppTextWidget(
        itemState.value?.name[locale] ?? '',
        textColor: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
        withBackground: true,
        suffix: AppIconWidget(
          iconData: Icons.arrow_drop_down_rounded,
          color: isEditingMode ? context.theme.textTheme.bodyLarge!.color : context.disabledColor,
        ),
      ),
      onChanged: (
        Marking? value,
      ) {
        itemState.value = value;

        onChange.call(
          value,
        );

        bird = ref
            .read(
              birdUpsertControllerProvider,
            )
            .bird;

        final controller = ref.read(
          birdUpsertControllerProvider.notifier,
        );

        controller.updateBird(
          value: bird.copyWith(
            markings: [value!],
          ),
        );
      },
    );
  }
}
