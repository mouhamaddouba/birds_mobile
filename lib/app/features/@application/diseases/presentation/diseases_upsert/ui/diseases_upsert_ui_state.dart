import '../../../models/disease.dart';

class DiseaseUpsertUiState {
  final bool isLoading;
  final Disease disease;
  final bool isEditingMode;
  final bool clearEditingMode;
  final List<DiseaseType> diseaseTypes;
  final List<int> birdIds;

  DiseaseUpsertUiState({
    required this.isLoading,
    required this.disease,
    required this.isEditingMode,
    required this.clearEditingMode,
    required this.diseaseTypes,
    required this.birdIds,
  });

  DiseaseUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          disease: Disease.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
          diseaseTypes: [],
          birdIds: [],
        );

  DiseaseUpsertUiState copyWith({
    bool? isLoading,
    Disease? disease,
    bool? isEditingMode,
    bool? clearEditingMode,
    List<DiseaseType>? diseaseTypes,
    List<int>? birdIds,
  }) =>
      DiseaseUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        disease: disease ?? this.disease,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
        diseaseTypes: diseaseTypes ?? this.diseaseTypes,
        birdIds: birdIds ?? this.birdIds,
      );
}
