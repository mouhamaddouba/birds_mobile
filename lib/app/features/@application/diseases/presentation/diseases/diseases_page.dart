import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases/widgets/views/diseases_floating_action_button_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../birds/birds/models/bird.dart';
import 'diseases_content.dart';
import 'providers/diseases_controller_provider.dart';
import 'widgets/views/diseases_app_bar_view.dart';

class DiseasesPage extends ConsumerStatefulWidget {
  final Bird? bird;

  const DiseasesPage({
    super.key,
    required this.bird,
  });

  @override
  ConsumerState<DiseasesPage> createState() => _DiseasesPageState();
}

class _DiseasesPageState extends ConsumerState<DiseasesPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          diseasesControllerProvider.notifier,
        );
        controller.afterViewReady(
          bird: widget.bird,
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
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: DiseasesAppBarView(),
      content: DiseasesContent(),
      floatingActionButton: DiseasesFloatingActionButtonView(),
      withHorizontalPadding: false,
    );
  }
}
