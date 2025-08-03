import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';

import '../../models/prevention.dart';
import 'prevention_upsert_content.dart';
import 'providers/prevention_upsert_controller_provider.dart';
import 'widgets/views/prevention_upsert_app_bar_view.dart';

class PreventionUpsertPage extends ConsumerStatefulWidget {
  final Prevention? prevention;
  final List<PreventionType> preventionTypes;

  const PreventionUpsertPage({
    super.key,
    required this.prevention,
    required this.preventionTypes,
  });

  @override
  ConsumerState<PreventionUpsertPage> createState() => _PreventionUpsertPageState();
}

class _PreventionUpsertPageState extends ConsumerState<PreventionUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          preventionUpsertControllerProvider.notifier,
        );

        controller.afterViewReady(
          prevention: widget.prevention,
          preventionTypes: widget.preventionTypes,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: PreventionUpsertAppBarView(),
      content: PreventionUpsertContent(),
    );
  }
}
