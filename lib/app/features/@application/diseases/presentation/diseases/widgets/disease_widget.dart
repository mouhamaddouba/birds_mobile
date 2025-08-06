import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases/routing/diseases_routing.dart';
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
import '../../../../../../global_widgets/app_text_widget.dart';
import '../../../../health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import '../../../models/disease.dart';
import '../providers/diseases_controller_provider.dart';
import '../providers/diseases_index_provider.dart';

class DiseaseWidget extends ConsumerWidget {
  const DiseaseWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      diseasesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      diseasesIndexProvider,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    final viewModel = viewModels[index];
    final name = viewModel.data.bird?.ringNumber ?? '';
    final diseaseType = viewModel.data.diseaseType?.name[locale] ?? '';
    final nextCheckupAt = viewModel.data.nextCheckupAt?.toIso8601String().toDate(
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
              nextCheckupAt ?? '',
            ),
          ],
        ),
        subtitle: diseaseType,
      ),
      onLongPress: () {
        _deleteAndEdit(
          context: context,
          ref: ref,
          disease: viewModel.data,
        );
      },
      onTap: () async {
        final healthInfo = ref
            .read(
              healthDashboardControllerProvider,
            )
            .healthInfo;

        await context.diseasesToDiseaseUpsert(
          disease: viewModel.data,
          diseaseTypes: healthInfo.diseaseTypes,
        );

        final controller = ref.read(
          diseasesControllerProvider.notifier,
        );

        controller.refresh(
          onFailure: (message, dialogTypeEnum) async {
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
    required Disease disease,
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
                diseasesControllerProvider.notifier,
              );
              await controller.delete(
                id: disease.id,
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
        //   await context.diseaseToDiseaseUpsert(
        //     disease: disease,
        //   );
        //
        //   final controller = ref.read(
        //     diseasesControllerProvider.notifier,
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
