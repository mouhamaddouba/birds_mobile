import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../diseases_upsert_controller.dart';
import '../ui/diseases_upsert_ui_state.dart';

final diseaseUpsertControllerProvider = NotifierProvider.autoDispose<DiseaseUpsertController, DiseaseUpsertUiState>(
  () {
    return DiseaseUpsertController();
  },
);
