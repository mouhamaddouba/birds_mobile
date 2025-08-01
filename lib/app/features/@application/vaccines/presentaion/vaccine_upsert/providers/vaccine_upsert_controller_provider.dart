import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../vaccine_upsert_controller.dart';
import '../ui/vaccine_upsert_ui_state.dart';

final vaccineUpsertControllerProvider = NotifierProvider.autoDispose<VaccineUpsertController, VaccineUpsertUiState>(
  () {
    return VaccineUpsertController();
  },
);
