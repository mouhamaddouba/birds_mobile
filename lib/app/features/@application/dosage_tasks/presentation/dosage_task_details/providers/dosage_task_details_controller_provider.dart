import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../dosage_task_details_controller.dart';
import '../ui/dosage_task_details_ui_state.dart';

final dosageTaskDetailsControllerProvider = NotifierProvider.autoDispose.family<DosageTaskDetailsController, DosageTaskDetailsUiState, int>(
  () {
    return DosageTaskDetailsController();
  },
);
