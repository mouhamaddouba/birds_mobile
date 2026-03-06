import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/breeding/domain/entities/breeding.dart';
import '../../domain/entities/best_pair.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'ui/breeding_list_ui_state.dart';
import 'view_models/breeding_view_model.dart';

class BreedingListController extends AutoDisposeNotifier<BreedingListUiState> {
  @override
  BreedingListUiState build() {
    ///region Lifecycle
    final state = _onInit();
    ref.onDispose(() => _onDispose());

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle
  BreedingListUiState _onInit() => BreedingListUiState.defaultObj();
  void _onDispose() {}

  ///endregion Lifecycle

  ///region Events
  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // Initial fetch
    await getBreedingRecords(onFailure: onFailure);
  }

  Future<void> getBreedingRecords({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    // Simulate API call
    await Future.delayed(
      const Duration(
        seconds: 1,
      ),
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final String season = state.selectedSeason?.toString() ?? 'all';
    String url;

    if (state.selectedBird != null) {
      url = AppUrls.breedingByBird(
        state.selectedBird!.id,
        season,
      );
    } else {
      url = AppUrls.breedingGetAll(
        season,
      );
    }

    await apiCaller.get(
      url: url,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      onSuccess: (
        dynamic data,
      ) async {
        // The API returns the list in data['breeding_records']
        final List<dynamic> recordsRaw = data['data']?['breeding_records'] ?? [];

        final breedingRecords = recordsRaw
            .map(
              (element) => Breeding.fromJson(
                element as Map<String, dynamic>,
              ),
            )
            .toList();

        final viewModels = breedingRecords
            .map(
              (element) => BreedingViewModel(
                data: element,
              ),
            )
            .toList();

        // Extract Stats from API if available
        final stats = data['data']?['statistics'];
        final totalPairs = int.tryParse(stats?['total_pairs']?.toString() ?? '') ?? breedingRecords.length;
        final totalYoungsters =
            int.tryParse(stats?['total_youngsters']?.toString() ?? '') ?? breedingRecords.fold<int>(0, (sum, item) => sum + (item.youngstersCount));
        final avgYoungstersPerPair =
            double.tryParse(stats?['avg_youngsters_per_pair']?.toString() ?? '') ?? (totalPairs > 0 ? totalYoungsters / totalPairs : 0.0);
        final boxLimit = int.tryParse(data['data']?['box_limit']?.toString() ?? '');

        final List<dynamic> bestPairsRaw = data['data']?['best_pairs'] ?? [];
        final bestPairs = bestPairsRaw
            .map(
              (e) => BestPair.fromJson(
                e,
              ),
            )
            .toList();

        final int currentYearRaw = int.tryParse(data['data']?['current_year']?.toString() ?? '') ?? DateTime.now().year;

        final List<int> derivedSeasons = [
          for (int i = currentYearRaw; i >= 2016; i--) i,
        ];

        state = state.copyWith(
          isLoading: false,
          breedingRecords: viewModels,
          totalPairs: totalPairs,
          totalYoungsters: totalYoungsters,
          avgYoungstersPerPair: avgYoungstersPerPair,
          bestPairs: bestPairs,
          seasons: derivedSeasons,
          selectedSeason: state.selectedSeason ?? currentYearRaw,
          boxLimit: boxLimit,
        );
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

  void updateSeason(
    int season, {
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      selectedSeason: season,
    );
    getBreedingRecords(onFailure: onFailure);
  }

  void clearSeason({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      selectedSeason: null,
      clearSelectedSeason: true,
    );
    getBreedingRecords(onFailure: onFailure);
  }

  void updateSelectedBird(
    Bird? bird, {
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      selectedBird: bird,
      clearSelectedBird: bird == null,
    );
    getBreedingRecords(onFailure: onFailure);
  }

  Future<void> setBoxLimit(
    int limit, {
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required VoidCallback onSuccess,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final int season = state.selectedSeason ?? DateTime.now().year;

    await apiCaller.post(
      url: AppUrls.breedingSetBoxLimit,
      token: await ref.read(authServiceProvider).token,
      data: {
        'season': season,
        'box_limit': limit,
      },
      onSuccess: (dynamic data) async {
        onSuccess();
        await getBreedingRecords(onFailure: onFailure);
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

  Future<void> deleteBreeding({
    required int id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required VoidCallback onSuccess,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.post(
      url: AppUrls.breedingDelete(id),
      token: await ref.read(authServiceProvider).token,
      data: {},
      onSuccess: (dynamic data) async {
        onSuccess();
        await getBreedingRecords(onFailure: onFailure);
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

  Future<void> refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await getBreedingRecords(onFailure: onFailure);
  }

  ///endregion Events
}
