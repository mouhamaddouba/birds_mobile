import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/model/vaccine.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import '../../../birds/birds/models/bird.dart';
import 'vaccines_content.dart';
import 'providers/vaccines_controller_provider.dart';
import 'widgets/views/vaccines_app_bar_view.dart';
import 'widgets/views/vaccines_floating_action_button_view.dart';

class VaccinesPage extends ConsumerStatefulWidget {
  final Bird? bird;

  const VaccinesPage({
    super.key,
    required this.bird,
  });

  @override
  ConsumerState<VaccinesPage> createState() => _VaccinesPageState();
}

class _VaccinesPageState extends ConsumerState<VaccinesPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          vaccinesControllerProvider.notifier,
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
      appBar: VaccinesAppBarView(),
      content: VaccinesContent(),
      withHorizontalPadding: false,
      floatingActionButton: VaccinesFloatingActionButtonView(),
    );
  }
}
