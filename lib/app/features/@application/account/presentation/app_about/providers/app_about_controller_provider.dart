import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_about_controller.dart';
import '../ui/app_about_ui_state.dart';

final appAboutControllerProvider = NotifierProvider.autoDispose<AppAboutController, AppAboutUiState>(
  () {
    return AppAboutController();
  },
);
