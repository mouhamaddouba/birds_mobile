import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/preventions/routing/preventions_routing.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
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
import '../../../../health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import '../../../models/prevention.dart';
import '../providers/prevention_index_provider.dart';
import '../providers/preventions_controller_provider.dart';

class PreventionWidget extends ConsumerWidget {
  const PreventionWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      preventionsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      preventionIndexProvider,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;


    final viewModel = viewModels[index];
    final name = viewModel.data.bird?.ringNumber ?? '';
    final nextDueDate = viewModel.data.nextDueDate?.toIso8601String().toDate(
          formatType: DateTimeTypeEnum.dateFormat06,
        );
    final preventionType = viewModel.data.preventionType?.name[locale] ?? '';

    return AppRippleWidget(
      child: AppListTileWidget(
        // title: name,
        subtitle: preventionType,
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
      ),
      onLongPress: () {
        _deleteAndEdit(
          context: context,
          ref: ref,
          prevention: viewModel.data,
        );
      },
      onTap: () async {
        final healthInfo = ref
            .read(
              healthDashboardControllerProvider,
            )
            .healthInfo;

        await context.preventionsToPreventionUpsert(
          prevention: viewModel.data,
          preventionTypes: healthInfo.preventionTypes,
        );

        final controller = ref.read(
          preventionsControllerProvider.notifier,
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
    required Prevention prevention,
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
                preventionsControllerProvider.notifier,
              );
              await controller.delete(
                id: prevention.id,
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
        //   await context.preventionsToPreventionUpsert(
        //     prevention: prevention,
        //   );
        //
        //   final controller = ref.read(
        //     preventionsControllerProvider.notifier,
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
