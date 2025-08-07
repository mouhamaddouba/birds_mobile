import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/markings_sheet/widgets/view/birds_sheet_list_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/markings_sheet/widgets/view/birds_sheet_search_field_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/markings_sheet/widgets/view/birds_sheet_submit_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import '../../../../global_widgets/app_no_data_found_widget.dart';
import 'providers/markings_sheet_controller_provider.dart';

class MarkingsSheetContent extends StatelessWidget {
  const MarkingsSheetContent({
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
              MarkingsSheetSearchFieldView(),

              // Space
              Gap(
                AppDimensions.marginOrPadding16,
              ),

              // Markings
              Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef ref,
                  Widget? widget,
                ) {
                  final isLoading = ref.watch(
                    markingsSheetControllerProvider.select(
                      (value) => value.isLoading,
                    ),
                  );

                  final isPaging = ref.watch(
                    markingsSheetControllerProvider.select(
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
                    markingsSheetControllerProvider.select(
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
                                markingsSheetControllerProvider.notifier,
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
                            child: MarkingsSheetListView().addMargin(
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
        MarkingsSheetSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
