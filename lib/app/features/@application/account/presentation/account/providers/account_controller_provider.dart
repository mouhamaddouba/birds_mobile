import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../account_controller.dart';
import '../ui/account_ui_state.dart';

final accountControllerProvider = NotifierProvider.autoDispose<AccountController, AccountUiState>(
      () {
    return AccountController();
  },
);
