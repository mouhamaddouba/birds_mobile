import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../bird_upsert_controller.dart';
import '../ui/bird_upsert_ui_state.dart';

final birdUpsertControllerProvider = NotifierProvider.autoDispose<BirdUpsertController, BirdUpsertUiState>(
  () {
    return BirdUpsertController();
  },
);
