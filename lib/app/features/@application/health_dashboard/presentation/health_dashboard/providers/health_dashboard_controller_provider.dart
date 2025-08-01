import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../health_dashboard_controller.dart';
import '../ui/health_dashboard_ui_state.dart';

final healthDashboardControllerProvider = NotifierProvider.autoDispose<HealthDashboardController, HealthDashboardUiState>(
  () {
    return HealthDashboardController();
  },
);
