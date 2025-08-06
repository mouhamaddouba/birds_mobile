import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../colors_sheet_controller.dart';
import '../ui/colors_sheet_ui_state.dart';

final colorsSheetControllerProvider = NotifierProvider.autoDispose<ColorsSheetController, ColorsSheetUiState>(
  () {
    return ColorsSheetController();
  },
);
