import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../account_update_controller.dart';
import '../ui/account_update_ui_state.dart';

final accountUpdateControllerProvider = NotifierProvider.autoDispose<AccountUpdateController, AccountUpdateUiState>(
  () {
    return AccountUpdateController();
  },
);
