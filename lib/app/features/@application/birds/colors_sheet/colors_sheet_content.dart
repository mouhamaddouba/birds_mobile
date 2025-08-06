import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/colors_sheet/widgets/view/colors_sheet_search_field_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/colors_sheet/widgets/view/colors_sheet_submit_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/values/app_dimensions.dart';
import '../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../global_widgets/app_no_data_found_widget.dart';
import '../../../../global_widgets/app_progress_widget.dart';
import 'widgets/view/colors_sheet_list_view.dart';
import 'providers/colors_sheet_controller_provider.dart';

class ColorsSheetContent extends StatelessWidget {
  const ColorsSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        Expanded(
          child: Column(
            children: [
              // Search
              ColorsSheetSearchFieldView(),

              // Space
              Gap(
                AppDimensions.marginOrPadding16,
              ),

              // Colors
              Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef ref,
                  Widget? widget,
                ) {
                  final isLoading = ref.watch(
                    colorsSheetControllerProvider.select(
                      (value) => value.isLoading,
                    ),
                  );

                  final isPaging = ref.watch(
                    colorsSheetControllerProvider.select(
                      (value) => value.isPaging,
                    ),
                  );

                  if (!isPaging && isLoading) {
                    return const Expanded(
                      child: Center(
                        child: AppProgressWidget(),
                      ),
                    );
                  }

                  final searchViewModels = ref.watch(
                    colorsSheetControllerProvider.select(
                      (value) => value.searchViewModels,
                    ),
                  );

                  return Expanded(
                    child: Column(
                      children: [
                        if (searchViewModels.isEmpty)
                          AppNoDataFoundWidget(
                            onRefresh: () {
                              final controller = ref.read(
                                colorsSheetControllerProvider.notifier,
                              );

                              controller.refresh(
                                onFailure: (
                                  String message,
                                  DialogTypeEnum dialogTypeEnum,
                                ) async {
                                  await context.showAlertDialog(
                                    message: message,
                                    dialogTypeEnum: dialogTypeEnum,
                                    onOk: () {
                                      context.pop();
                                    },
                                  );
                                },
                              );
                            },
                          ),

                        // List view
                        if (searchViewModels.isNotEmpty)
                          Expanded(
                            child: ColorsSheetListView().addMargin(
                              bottom: AppDimensions.marginOrPadding16,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        ColorsSheetSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
