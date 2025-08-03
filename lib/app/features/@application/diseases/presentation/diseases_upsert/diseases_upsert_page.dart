import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';

import '../../models/disease.dart';
import 'diseases_upsert_content.dart';
import 'providers/diseases_upsert_controller_provider.dart';
import 'widgets/views/diseases_upsert_app_bar_view.dart';

class DiseaseUpsertPage extends ConsumerStatefulWidget {
  final Disease? disease;
  final List<DiseaseType> diseaseTypes;

  const DiseaseUpsertPage({
    super.key,
    required this.disease,
    required this.diseaseTypes,
  });

  @override
  ConsumerState<DiseaseUpsertPage> createState() => _DiseaseUpsertPageState();
}

class _DiseaseUpsertPageState extends ConsumerState<DiseaseUpsertPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          diseaseUpsertControllerProvider.notifier,
        );

        controller.afterViewReady(
          disease: widget.disease,
          diseaseTypes: widget.diseaseTypes,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: DiseaseUpsertAppBarView(),
      content: DiseaseUpsertContent(),
    );
  }
}
