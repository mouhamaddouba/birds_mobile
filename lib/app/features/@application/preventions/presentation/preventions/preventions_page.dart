import 'package:bird_matching_app/app/features/@application/preventions/presentation/preventions/widgets/views/preventions_floating_action_button_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../birds/birds/models/bird.dart';
import 'preventions_content.dart';
import 'providers/preventions_controller_provider.dart';
import 'widgets/views/preventions_app_bar_view.dart';

class PreventionsPage extends ConsumerStatefulWidget {
  final Bird? bird;

  const PreventionsPage({
    super.key,
    required this.bird,
  });

  @override
  ConsumerState<PreventionsPage> createState() => _PreventionsPageState();
}

class _PreventionsPageState extends ConsumerState<PreventionsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          preventionsControllerProvider.notifier,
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
      appBar: PreventionsAppBarView(),
      content: PreventionsContent(),
      floatingActionButton: PreventionsFloatingActionButtonView(),
      withHorizontalPadding: false,
    );
  }
}
