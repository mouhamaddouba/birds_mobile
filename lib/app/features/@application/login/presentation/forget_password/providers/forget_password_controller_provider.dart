import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../forget_password_controller.dart';
import '../ui/forget_password_ui_state.dart';

final forgetPasswordControllerProvider = NotifierProvider.autoDispose<ForgetPasswordController, ForgetPasswordUiState>(
  () {
    return ForgetPasswordController();
  },
);
