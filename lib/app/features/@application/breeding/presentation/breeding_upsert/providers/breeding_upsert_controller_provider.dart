import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../breeding_upsert_controller.dart';
import '../ui/breeding_upsert_ui_state.dart';

final breedingUpsertControllerProvider = NotifierProvider.autoDispose<BreedingUpsertController, BreedingUpsertUiState>(
  () {
    return BreedingUpsertController();
  },
);

extension BreedingUpsertControllerProviderExtension on WidgetRef {
  BreedingUpsertController get breedingUpsertController => read(
        breedingUpsertControllerProvider.notifier,
      );
}
