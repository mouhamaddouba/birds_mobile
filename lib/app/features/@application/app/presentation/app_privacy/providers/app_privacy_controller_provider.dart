import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_privacy_controller.dart';
import '../ui/app_privacy_ui_state.dart';

final appPrivacyControllerProvider = NotifierProvider.autoDispose<AppPrivacyController, AppPrivacyUiState>(
  () {
    return AppPrivacyController();
  },
);
