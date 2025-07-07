import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../password_update_controller.dart';
import '../ui/account_update_ui_state.dart';

final passwordUpdateControllerProvider = NotifierProvider.autoDispose<PasswordUpdateController, PasswordUpdateUiState>(
  () {
    return PasswordUpdateController();
  },
);
