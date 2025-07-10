import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_contact_controller.dart';
import '../ui/app_contact_ui_state.dart';

final appContactControllerProvider = NotifierProvider.autoDispose<AppContactController, AppContactUiState>(
  () {
    return AppContactController();
  },
);
