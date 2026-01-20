import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/patterns_sheet/widgets/view/patterns_sheet_list_view.dart';
import 'package:birds_mobile/app/features/@application/birds/patterns_sheet/widgets/view/patterns_sheet_search_field_view.dart';
import 'package:birds_mobile/app/features/@application/birds/patterns_sheet/widgets/view/patterns_sheet_submit_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'providers/patterns_sheet_controller_provider.dart';

class PatternsSheetContent extends StatelessWidget {
  const PatternsSheetContent({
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
              const PatternsSheetSearchFieldView(),

              // Space
              Gap(
                AppDimensions.marginOrPadding16,
              ),

              // Patterns
              Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef ref,
                  Widget? widget,
                ) {
                  final isLoading = ref.watch(
                    patternsSheetControllerProvider.select(
                      (value) => value.isLoading,
                    ),
                  );

                  final isPaging = ref.watch(
                    patternsSheetControllerProvider.select(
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
                    patternsSheetControllerProvider.select(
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
                                patternsSheetControllerProvider.notifier,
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
                            child: const PatternsSheetListView().addMargin(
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
        const PatternsSheetSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
