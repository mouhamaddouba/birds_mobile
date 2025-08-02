import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../prevention_upsert_controller.dart';
import '../ui/prevention_upsert_ui_state.dart';

final preventionUpsertControllerProvider = NotifierProvider.autoDispose<PreventionUpsertController, PreventionUpsertUiState>(
  () {
    return PreventionUpsertController();
  },
);
