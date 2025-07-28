import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../birds_sheet_controller.dart';
import '../ui/birds_sheet_ui_state.dart';

final birdsSheetControllerProvider = NotifierProvider.autoDispose<BirdsSheetController, BirdsSheetUiState>(
  () {
    return BirdsSheetController();
  },
);
