import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../markings_sheet_controller.dart';
import '../ui/markings_sheet_ui_state.dart';

final markingsSheetControllerProvider = NotifierProvider.autoDispose<MarkingsSheetController, MarkingsSheetUiState>(
  () {
    return MarkingsSheetController();
  },
);
