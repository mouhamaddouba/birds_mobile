import '../view_models/breeding_view_model.dart';
import '../../../domain/entities/best_pair.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class BreedingListUiState {
  final bool isLoading;
  final String? errorMessage;
  final List<BreedingViewModel> breedingRecords;

  // Stats
  final int totalPairs;
  final int totalYoungsters;
  final double avgYoungstersPerPair;

  // Filters
  final List<int> seasons;
  final int? selectedSeason;
  final Bird? selectedBird;
  final List<BestPair> bestPairs;
  final int? boxLimit;

  BreedingListUiState({
    required this.isLoading,
    this.errorMessage,
    required this.breedingRecords,
    required this.totalPairs,
    required this.totalYoungsters,
    required this.avgYoungstersPerPair,
    required this.seasons,
    this.selectedSeason,
    this.selectedBird,
    this.bestPairs = const [],
    this.boxLimit,
  });

  factory BreedingListUiState.defaultObj() => BreedingListUiState(
        isLoading: true,
        breedingRecords: [],
        totalPairs: 0,
        totalYoungsters: 0,
        avgYoungstersPerPair: 0.0,
        seasons: [],
        bestPairs: [],
        boxLimit: null,
      );

  BreedingListUiState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<BreedingViewModel>? breedingRecords,
    int? totalPairs,
    int? totalYoungsters,
    double? avgYoungstersPerPair,
    List<int>? seasons,
    int? selectedSeason,
    bool clearSelectedSeason = false,
    Bird? selectedBird,
    bool clearSelectedBird = false,
    List<BestPair>? bestPairs,
    int? boxLimit,
  }) =>
      BreedingListUiState(
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
        breedingRecords: breedingRecords ?? this.breedingRecords,
        totalPairs: totalPairs ?? this.totalPairs,
        totalYoungsters: totalYoungsters ?? this.totalYoungsters,
        avgYoungstersPerPair: avgYoungstersPerPair ?? this.avgYoungstersPerPair,
        seasons: seasons ?? this.seasons,
        selectedSeason: clearSelectedSeason ? null : (selectedSeason ?? this.selectedSeason),
        selectedBird: clearSelectedBird ? null : (selectedBird ?? this.selectedBird),
        bestPairs: bestPairs ?? this.bestPairs,
        boxLimit: boxLimit ?? this.boxLimit,
      );
}
