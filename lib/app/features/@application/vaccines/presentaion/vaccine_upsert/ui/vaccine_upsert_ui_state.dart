import '../../model/vaccine.dart';

class VaccineUpsertUiState {
  final bool isLoading;
  final Vaccine vaccine;
  final bool isEditingMode;
  final bool clearEditingMode;

  VaccineUpsertUiState({
    required this.isLoading,
    required this.vaccine,
    required this.isEditingMode,
    required this.clearEditingMode,
  });

  VaccineUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          vaccine: Vaccine.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
        );

  VaccineUpsertUiState copyWith({
    bool? isLoading,
    Vaccine? vaccine,
    bool? isEditingMode,
    bool? clearEditingMode,
  }) =>
      VaccineUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        vaccine: vaccine ?? this.vaccine,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
      );
}
