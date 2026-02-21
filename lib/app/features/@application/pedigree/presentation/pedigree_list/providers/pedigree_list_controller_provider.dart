import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../pedigree_list_controller.dart';
import '../ui/pedigree_list_ui_state.dart';

final pedigreeListControllerProvider = NotifierProvider.autoDispose<PedigreeListController, PedigreeListUiState>(
  () {
    return PedigreeListController();
  },
);
