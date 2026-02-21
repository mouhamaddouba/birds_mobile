import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../breeding_list_controller.dart';
import '../ui/breeding_list_ui_state.dart';

final breedingListControllerProvider = NotifierProvider.autoDispose<BreedingListController, BreedingListUiState>(
  () {
    return BreedingListController();
  },
);

extension BreedingListControllerProviderWidgetRefExtension on WidgetRef {
  BreedingListController get breedingListController => read(
        breedingListControllerProvider.notifier,
      );
}

extension BreedingListControllerProviderRefExtension on Ref {
  BreedingListController get breedingListController => read(
        breedingListControllerProvider.notifier,
      );
}
