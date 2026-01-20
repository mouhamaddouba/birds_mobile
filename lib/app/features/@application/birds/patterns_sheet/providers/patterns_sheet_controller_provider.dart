import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../patterns_sheet_controller.dart';
import '../ui/patterns_sheet_ui_state.dart';

final patternsSheetControllerProvider = NotifierProvider.autoDispose<PatternsSheetController, PatternsSheetUiState>(
  () {
    return PatternsSheetController();
  },
);
