import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import 'ui/health_dashboard_ui_state.dart';

class HealthDashboardController extends AutoDisposeNotifier<HealthDashboardUiState> {
  @override
  HealthDashboardUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  HealthDashboardUiState _onInit() => HealthDashboardUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {}

  void updateState({
    required HealthDashboardUiState newState,
  }) {
    state = newState;
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
