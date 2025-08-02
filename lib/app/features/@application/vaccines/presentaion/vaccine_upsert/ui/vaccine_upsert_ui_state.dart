import '../../model/vaccine.dart';

class VaccineUpsertUiState {
  final bool isLoading;
  final Vaccine vaccine;
  final bool isEditingMode;

  VaccineUpsertUiState({
    required this.isLoading,
    required this.vaccine,
    required this.isEditingMode,
  });

  VaccineUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          vaccine: Vaccine.defaultObj(),
          isEditingMode: false,
        );

  VaccineUpsertUiState copyWith({
    bool? isLoading,
    Vaccine? vaccine,
    bool? isEditingMode,
  }) =>
      VaccineUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        vaccine: vaccine ?? this.vaccine,
        isEditingMode: isEditingMode ?? this.isEditingMode,
      );
}
