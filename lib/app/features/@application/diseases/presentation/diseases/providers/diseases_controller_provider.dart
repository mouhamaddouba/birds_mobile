import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../diseases_controller.dart';
import '../ui/diseases_ui_state.dart';

final diseasesControllerProvider = NotifierProvider.autoDispose<DiseasesController, DiseasesUiState>(
  () {
    return DiseasesController();
  },
);
