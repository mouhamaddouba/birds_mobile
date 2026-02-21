import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../dosage_tasks_controller.dart';
import '../ui/dosage_tasks_ui_state.dart';

final dosageTasksControllerProvider = NotifierProvider.autoDispose<DosageTasksController, DosageTasksUiState>(
  () {
    return DosageTasksController();
  },
);

extension DosageTasksControllerProviderWidgetRefExtension on WidgetRef {
  DosageTasksController get dosageTasksController => read(
        dosageTasksControllerProvider.notifier,
      );
}

extension DosageTasksControllerProviderRefExtension on Ref {
  DosageTasksController get dosageTasksController => read(
        dosageTasksControllerProvider.notifier,
      );
}
