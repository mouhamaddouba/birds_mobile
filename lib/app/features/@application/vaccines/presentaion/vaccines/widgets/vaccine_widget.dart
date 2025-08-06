import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/routing/vaccines_routing.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_list_tile_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_ripple_widget.dart';

import '../../../../../../../l10n/app_localization.dart';
import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../core/storage/app_storage.dart';
import '../../../../../../core/storage/app_storage_provider.dart';
import '../../../../../../core/values/constants/enums/date_time_type_enum.dart';
import '../../../../../../global_widgets/app_text_widget.dart';
import '../../model/vaccine.dart';
import '../providers/vaccines_controller_provider.dart';
import '../providers/vaccines_index_provider.dart';

class VaccineWidget extends ConsumerWidget {
  const VaccineWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      vaccinesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      vaccinesIndexProvider,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;


    final viewModel = viewModels[index];
    final name = viewModel.data.bird?.ringNumber ?? '';
    final vaccineType = viewModel.data.vaccineType?.name[locale] ?? '';
    final nextDueDate = viewModel.data.nextDueDate?.toIso8601String().toDate(
          formatType: DateTimeTypeEnum.dateFormat06,
        );

    return AppRippleWidget(
      child: AppListTileWidget(
        titleWidget: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTextWidget(
              name,
            ),
            AppTextWidget(
              nextDueDate ?? '',
            ),
          ],
        ),
        subtitle: vaccineType ?? '',
      ),
      onLongPress: () {
        _deleteAndEdit(
          context: context,
          ref: ref,
          vaccine: viewModel.data,
        );
      },
      onTap: () async {
        final healthInfo = ref
            .read(
              healthDashboardControllerProvider,
            )
            .healthInfo;

        await context.vaccineToVaccineUpsert(
          vaccine: viewModel.data,
          vaccineTypes: healthInfo.vaccineTypes,
        );

        final controller = ref.watch(
          vaccinesControllerProvider.notifier,
        );
        controller.refresh(
          onFailure: (
            message,
            dialogTypeEnum,
          ) async {
            context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }

  Future<void> _deleteAndEdit({
    required BuildContext context,
    required WidgetRef ref,
    required Vaccine vaccine,
  }) async {
    final result = await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: GeneralOperationSheetView(
        // withEdit: true,
        withDelete: true,
        onDelete: () async {
          context.pop();

          await context.showAlertDialog(
            message: context.localization.areYouSureYouWantToDelete,
            dialogTypeEnum: DialogTypeEnum.danger,
            textOk: context.localization.delete,
            onCancel: () {
              context.pop();
            },
            onOk: () async {
              context.pop();

              final controller = ref.read(
                vaccinesControllerProvider.notifier,
              );
              await controller.delete(
                id: vaccine.id,
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogTypeEnum,
                  );
                },
              );
            },
          );
        },
        // onEdit: () async {
        //   context.pop();
        //
        //   await context.vaccineToVaccineUpsert(
        //     vaccine: vaccine,
        //   );
        //
        //   final controller = ref.read(
        //     vaccinesControllerProvider.notifier,
        //   );
        //   controller.refresh(
        //     onFailure: (
        //       message,
        //       dialogTypeEnum,
        //     ) async {
        //       await context.showAlertDialog(
        //         message: message,
        //         dialogTypeEnum: dialogTypeEnum,
        //       );
        //     },
        //   );
        // },
      ),
    );
  }
}
