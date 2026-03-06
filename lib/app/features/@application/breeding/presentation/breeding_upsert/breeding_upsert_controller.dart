import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../domain/entities/breeding.dart';
import 'ui/breeding_upsert_ui_state.dart';
import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class BreedingUpsertController extends AutoDisposeNotifier<BreedingUpsertUiState> {
  @override
  BreedingUpsertUiState build() {
    ///region Lifecycle
    final state = _onInit();
    ref.onDispose(() => _onDispose());

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle
  BreedingUpsertUiState _onInit() => BreedingUpsertUiState.defaultObj();
  void _onDispose() {}

  ///endregion Lifecycle

  ///region Events
  Future<void> afterViewReady({
    int? id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      id: id,
      isLoading: true,
      isEditingMode: id == null,
    );

    await getInitialData(onFailure: onFailure);

    if (id != null) {
      await get(id: id, onFailure: onFailure);
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getInitialData({
    int? year,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final apiCaller = ref.read(apiCallerProvider);
    final url = AppUrls.breedingCreate(year ?? DateTime.now().year);

    await apiCaller.get(
      url: url,
      token: await ref.read(authServiceProvider).token,
      onSuccess: (dynamic data) async {
        final responseData = data['data'];

        // Parse Lists
        final seasons = (responseData['years'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList() ?? [];
        final boxes = (responseData['boxes'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList() ?? [];

        final cockBirds = (responseData['cock_birds'] as List?)?.map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList() ?? [];

        final henBirds = (responseData['hen_birds'] as List?)?.map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList() ?? [];

        final fosterBirds = (responseData['foster_birds'] as List?)?.map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList() ?? [];

        // Handle Default Dates
        Breeding currentBreeding = state.breeding;
        if (state.isEditingMode) {
          // Only set defaults if creating new (isEditingMode is true when id is null in ui state constructor, wait, logic in afterViewReady says isEditingMode: id == null)
          // Actually create/init logic usually implies isEditingMode = true.
          // Let's check logic: afterViewReady: isEditingMode: id == null.
          // So if id == null, we are creating.
          if (state.id == null) {
            final defaultDates = responseData['default_dates'];
            if (defaultDates != null) {
              currentBreeding = currentBreeding.copyWith(
                matingDate: defaultDates['pair_date'],
                firstEggDate: defaultDates['first_egg_date'],
                secondEggDate: defaultDates['second_egg_date'],
                firstEggHatchDate: defaultDates['first_egg_hatch'],
                secondEggHatchDate: defaultDates['second_egg_hatch'],
                breedingSeason: int.tryParse(responseData['current_year']?.toString() ?? '') ?? DateTime.now().year,
              );
            }
          }
        }

        if (year != null) {
          currentBreeding = currentBreeding.copyWith(
            breedingSeason: year,
          );
        }

        state = state.copyWith(
          seasons: seasons,
          boxes: boxes,
          cockBirds: cockBirds,
          henBirds: henBirds,
          fosterBirds: fosterBirds,
          breeding: currentBreeding,
          isLoading: false,
        );
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isLoading: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  Future<void> get({
    required int id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    final url = AppUrls.breedingGet(
      id,
    );

    await apiCaller.get(
      url: url,
      token: await ref.read(authServiceProvider).token,
      onSuccess: (
        dynamic data,
      ) {
        final breeding = Breeding.fromJson(
          data['data'],
        );

        // Merge foster birds from the breeding response into the fosterBirds list
        final updatedFosterBirds = [...state.fosterBirds];
        if (breeding.firstEggFoster != null && !updatedFosterBirds.any((b) => b.id == breeding.firstEggFoster!.id)) {
          updatedFosterBirds.add(breeding.firstEggFoster!);
        }
        if (breeding.secondEggFoster != null && !updatedFosterBirds.any((b) => b.id == breeding.secondEggFoster!.id)) {
          updatedFosterBirds.add(breeding.secondEggFoster!);
        }

        // Merge cock and hen birds from the breeding response into their respective lists
        final updatedCockBirds = [...state.cockBirds];
        if (breeding.cockBird != null && !updatedCockBirds.any((b) => b.id == breeding.cockBird!.id)) {
          updatedCockBirds.add(breeding.cockBird!);
        }

        final updatedHenBirds = [...state.henBirds];
        if (breeding.henBird != null && !updatedHenBirds.any((b) => b.id == breeding.henBird!.id)) {
          updatedHenBirds.add(breeding.henBird!);
        }

        state = state.copyWith(
          isLoading: false,
          breeding: breeding,
          isEditingMode: true,
          fosterBirds: updatedFosterBirds,
          cockBirds: updatedCockBirds,
          henBirds: updatedHenBirds,
        );

        // Fetch foster egg dates for existing foster birds
        if (breeding.firstEggFosterId != null) {
          fetchFosterEggDates(
            isFirstEgg: true,
            fosterBirdId: breeding.firstEggFosterId!,
          );
        }
        if (breeding.secondEggFosterId != null) {
          fetchFosterEggDates(
            isFirstEgg: false,
            fosterBirdId: breeding.secondEggFosterId!,
          );
        }
      },
      onError: (
        key,
        errorMessage,
      ) {
        state = state.copyWith(
          isLoading: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> upsert({
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(isLoading: true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    state = state.copyWith(isLoading: false);
    await onSuccess();
  }

  void updateBreeding(
    Breeding breeding,
  ) {
    state = state.copyWith(
      breeding: breeding,
    );
  }

  void toggleEditingMode() {
    state = state.copyWith(
      isEditingMode: !state.isEditingMode,
    );
  }

  void updateCockBird({
    Bird? bird,
  }) {
    final current = state.breeding;
    final updatedBreeding = current.copyWith(
      cockBirdId: bird?.id ?? 0,
      cockBird: bird,
    );

    var updatedCockBirds = [...state.cockBirds];
    if (bird != null && !updatedCockBirds.any((b) => b.id == bird.id)) {
      updatedCockBirds.add(bird);
    }

    state = state.copyWith(
      breeding: updatedBreeding,
      cockBirds: updatedCockBirds,
    );
  }

  void updateHenBird({
    Bird? bird,
  }) {
    final current = state.breeding;
    final updatedBreeding = current.copyWith(
      henBirdId: bird?.id ?? 0,
      henBird: bird,
    );

    var updatedHenBirds = [...state.henBirds];
    if (bird != null && !updatedHenBirds.any((b) => b.id == bird.id)) {
      updatedHenBirds.add(bird);
    }

    state = state.copyWith(
      breeding: updatedBreeding,
      henBirds: updatedHenBirds,
    );
  }

  void updateFosterBird({
    Bird? bird,
    required bool isFirstEgg,
  }) {
    final current = state.breeding;
    final updatedBreeding = isFirstEgg
        ? current.copyWith(
            firstEggFosterId: bird?.id,
            firstEggFoster: bird,
            clearFirstEggFosterId: bird == null,
            clearFirstEggFoster: bird == null,
          )
        : current.copyWith(
            secondEggFosterId: bird?.id,
            secondEggFoster: bird,
            clearSecondEggFosterId: bird == null,
            clearSecondEggFoster: bird == null,
          );

    var updatedFosterBirds = [...state.fosterBirds];
    if (bird != null && !updatedFosterBirds.any((b) => b.id == bird.id)) {
      updatedFosterBirds.add(bird);
    }

    state = state.copyWith(
      breeding: updatedBreeding,
      fosterBirds: updatedFosterBirds,
    );
  }

  Future<void> fetchFosterEggDates({
    required bool isFirstEgg,
    required int fosterBirdId,
  }) async {
    state = state.copyWith(
      isLoadingFirstEggFosterDates: isFirstEgg ? true : null,
      isLoadingSecondEggFosterDates: isFirstEgg ? null : true,
    );

    final apiCaller = ref.read(apiCallerProvider);
    final url = AppUrls.fosterBirdEggDates(fosterBirdId);

    await apiCaller.get(
      url: url,
      token: await ref.read(authServiceProvider).token,
      onSuccess: (dynamic data) {
        final responseData = data['data'];
        final eggDates = (responseData['egg_dates'] as List?)?.map((e) => e.toString()).toList() ?? [];
        final breedingId = int.tryParse(responseData['breeding_id']?.toString() ?? '');

        state = state.copyWith(
          firstEggFosterEggDates: isFirstEgg ? eggDates : null,
          secondEggFosterEggDates: isFirstEgg ? null : eggDates,
          isLoadingFirstEggFosterDates: isFirstEgg ? false : null,
          isLoadingSecondEggFosterDates: isFirstEgg ? null : false,
          firstEggFosterBreedingId: isFirstEgg ? breedingId : null,
          secondEggFosterBreedingId: isFirstEgg ? null : breedingId,
        );
      },
      onError: (key, errorMessage) {
        state = state.copyWith(
          isLoadingFirstEggFosterDates: isFirstEgg ? false : null,
          isLoadingSecondEggFosterDates: isFirstEgg ? null : false,
        );
      },
    );
  }

  void clearFosterEggDates({required bool isFirstEgg}) {
    state = state.copyWith(
      firstEggFosterEggDates: isFirstEgg ? [] : null,
      secondEggFosterEggDates: isFirstEgg ? null : [],
      firstEggFosterBreedingId: isFirstEgg ? 0 : null,
      secondEggFosterBreedingId: isFirstEgg ? null : 0,
    );
  }

  ///endregion Events
}
