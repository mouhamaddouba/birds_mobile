import '../../../../birds/birds/models/bird.dart';
import '../../model/vaccine.dart';

class VaccineUpsertUiState {
  final bool isLoading;
  final Vaccine vaccine;
  final bool isEditingMode;
  final bool clearEditingMode;
  final List<VaccineType> vaccineTypes;
  final List<Bird> birds;

  VaccineUpsertUiState({
    required this.isLoading,
    required this.vaccine,
    required this.isEditingMode,
    required this.clearEditingMode,
    required this.vaccineTypes,
    required this.birds,
  });

  VaccineUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          vaccine: Vaccine.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
          vaccineTypes: [],
          birds: [],
        );

  VaccineUpsertUiState copyWith({
    bool? isLoading,
    Vaccine? vaccine,
    bool? isEditingMode,
    bool? clearEditingMode,
    List<VaccineType>? vaccineTypes,
    List<Bird>? birds,
  }) =>
      VaccineUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        vaccine: vaccine ?? this.vaccine,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
        vaccineTypes: vaccineTypes ?? this.vaccineTypes,
        birds: birds ?? this.birds,
      );
}
