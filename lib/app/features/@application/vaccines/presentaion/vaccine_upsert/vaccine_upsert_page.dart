import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';

import '../model/vaccine.dart';
import 'vaccine_upsert_content.dart';
import 'providers/vaccine_upsert_controller_provider.dart';
import 'widgets/views/vaccine_upsert_app_bar_view.dart';

class VaccineUpsertPage extends ConsumerStatefulWidget {
  final Vaccine? vaccine;
  final List<VaccineType>? vaccineTypes;

  const VaccineUpsertPage({
    super.key,
    required this.vaccine,
    required this.vaccineTypes,
  });

  @override
  ConsumerState<VaccineUpsertPage> createState() => _VaccineUpsertPageState();
}

class _VaccineUpsertPageState extends ConsumerState<VaccineUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          vaccineUpsertControllerProvider.notifier,
        );

        controller.afterViewReady(
          vaccine: widget.vaccine,
          vaccineTypes: widget.vaccineTypes,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: VaccineUpsertAppBarView(),
      content: VaccineUpsertContent(),
    );
  }
}
