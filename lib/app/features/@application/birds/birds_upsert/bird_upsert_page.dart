import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

import 'bird_upsert_content.dart';
import 'providers/bird_upsert_controller_provider.dart';
import 'widgets/views/bird_upsert_app_bar_view.dart';

class BirdUpsertPage extends ConsumerStatefulWidget {
  final int? id;
  final bool isFoster;
  final int? year;
  final Bird? sire;
  final Bird? dam;

  const BirdUpsertPage({
    super.key,
    required this.id,
    required this.isFoster,
    this.year,
    this.sire,
    this.dam,
  });

  @override
  ConsumerState<BirdUpsertPage> createState() => _BirdUpsertPageState();
}

class _BirdUpsertPageState extends ConsumerState<BirdUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          birdUpsertControllerProvider.notifier,
        );
        controller.afterViewReady(
          id: widget.id,
          isFoster: widget.isFoster,
          year: widget.year,
          sire: widget.sire,
          dam: widget.dam,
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
      appBar: BirdUpsertAppBarView(
        titleAppBar: context.localization.birdInfo,
      ),
      content: BirdUpsertContent(),
    );
  }
}
