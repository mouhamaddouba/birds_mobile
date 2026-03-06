import '../../../domain/entities/breeding.dart';
import '../../../../birds/birds/models/bird.dart';

class BreedingUpsertUiState {
  final bool isLoading;
  final bool isUpserting;
  final int? id;
  final bool isEditingMode;
  final Breeding breeding;

  // Options for dropdowns
  final List<int> seasons;
  final List<int> boxes;
  final List<Bird> cockBirds;
  final List<Bird> henBirds;
  final List<Bird> fosterBirds;

  // Foster bird egg dates
  final List<String> firstEggFosterEggDates;
  final List<String> secondEggFosterEggDates;
  final bool isLoadingFirstEggFosterDates;
  final bool isLoadingSecondEggFosterDates;
  final int? firstEggFosterBreedingId;
  final int? secondEggFosterBreedingId;

  BreedingUpsertUiState({
    required this.isLoading,
    this.isUpserting = false,
    this.id,
    required this.isEditingMode,
    required this.breeding,
    required this.seasons,
    required this.boxes,
    required this.cockBirds,
    required this.henBirds,
    required this.fosterBirds,
    this.firstEggFosterEggDates = const [],
    this.secondEggFosterEggDates = const [],
    this.isLoadingFirstEggFosterDates = false,
    this.isLoadingSecondEggFosterDates = false,
    this.firstEggFosterBreedingId,
    this.secondEggFosterBreedingId,
  });

  factory BreedingUpsertUiState.defaultObj() => BreedingUpsertUiState(
        isLoading: true,
        isUpserting: false,
        isEditingMode: true,
        breeding: Breeding.defaultObj(),
        seasons: [],
        boxes: [],
        cockBirds: [],
        henBirds: [],
        fosterBirds: [],
      );

  BreedingUpsertUiState copyWith({
    bool? isLoading,
    bool? isUpserting,
    int? id,
    bool? isEditingMode,
    Breeding? breeding,
    List<int>? seasons,
    List<int>? boxes,
    List<Bird>? cockBirds,
    List<Bird>? henBirds,
    List<Bird>? fosterBirds,
    List<String>? firstEggFosterEggDates,
    List<String>? secondEggFosterEggDates,
    bool? isLoadingFirstEggFosterDates,
    bool? isLoadingSecondEggFosterDates,
    int? firstEggFosterBreedingId,
    int? secondEggFosterBreedingId,
  }) {
    return BreedingUpsertUiState(
      isLoading: isLoading ?? this.isLoading,
      isUpserting: isUpserting ?? this.isUpserting,
      id: id ?? this.id,
      isEditingMode: isEditingMode ?? this.isEditingMode,
      breeding: breeding ?? this.breeding,
      seasons: seasons ?? this.seasons,
      boxes: boxes ?? this.boxes,
      cockBirds: cockBirds ?? this.cockBirds,
      henBirds: henBirds ?? this.henBirds,
      fosterBirds: fosterBirds ?? this.fosterBirds,
      firstEggFosterEggDates: firstEggFosterEggDates ?? this.firstEggFosterEggDates,
      secondEggFosterEggDates: secondEggFosterEggDates ?? this.secondEggFosterEggDates,
      isLoadingFirstEggFosterDates: isLoadingFirstEggFosterDates ?? this.isLoadingFirstEggFosterDates,
      isLoadingSecondEggFosterDates: isLoadingSecondEggFosterDates ?? this.isLoadingSecondEggFosterDates,
      firstEggFosterBreedingId: firstEggFosterBreedingId ?? this.firstEggFosterBreedingId,
      secondEggFosterBreedingId: secondEggFosterBreedingId ?? this.secondEggFosterBreedingId,
    );
  }
}
