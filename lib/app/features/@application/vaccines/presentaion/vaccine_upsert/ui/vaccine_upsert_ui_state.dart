import '../../model/vaccine.dart';

class VaccineUpsertUiState {
  final bool isLoading;
  final Vaccine vaccine;
  final bool isEditingMode;
  final bool clearEditingMode;
  final List<VaccineType> vaccineTypes;
  final List<int> birdIds;

  VaccineUpsertUiState({
    required this.isLoading,
    required this.vaccine,
    required this.isEditingMode,
    required this.clearEditingMode,
    required this.vaccineTypes,
    required this.birdIds,
  });

  VaccineUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          vaccine: Vaccine.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
          vaccineTypes: [],
          birdIds: [],
        );

  VaccineUpsertUiState copyWith({
    bool? isLoading,
    Vaccine? vaccine,
    bool? isEditingMode,
    bool? clearEditingMode,
    List<VaccineType>? vaccineTypes,
    List<int>? birdIds,
  }) =>
      VaccineUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        vaccine: vaccine ?? this.vaccine,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
        vaccineTypes: vaccineTypes ?? this.vaccineTypes,
        birdIds: birdIds ?? this.birdIds,
      );
}
