import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../pedigree_details_controller.dart';
import '../ui/pedigree_details_ui_state.dart';

final pedigreeDetailsControllerProvider = NotifierProvider.autoDispose.family<PedigreeDetailsController, PedigreeDetailsUiState, int>(
  () {
    return PedigreeDetailsController();
  },
);
