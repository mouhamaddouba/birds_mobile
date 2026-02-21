import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../foster_schedule_controller.dart';
import '../ui/foster_schedule_ui_state.dart';

final fosterScheduleControllerProvider = AutoDisposeNotifierProvider<FosterScheduleController, FosterScheduleUiState>(
  () {
    return FosterScheduleController();
  },
);
