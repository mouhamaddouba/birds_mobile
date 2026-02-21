import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'breeding_upsert_content.dart';
import 'widgets/views/breeding_upsert_app_bar_view.dart';
import 'providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertPage extends ConsumerStatefulWidget {
  final int? id;

  const BreedingUpsertPage({
    super.key,
    this.id,
  });

  @override
  ConsumerState<BreedingUpsertPage> createState() => _BreedingUpsertPageState();
}

class _BreedingUpsertPageState extends ConsumerState<BreedingUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          breedingUpsertControllerProvider.notifier,
        );
        controller.afterViewReady(
          id: widget.id,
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
    return const AppBasePage(
      withHorizontalPadding: false,
      appBar: BreedingUpsertAppBarView(),
      content: BreedingUpsertContent(),
    );
  }
}
