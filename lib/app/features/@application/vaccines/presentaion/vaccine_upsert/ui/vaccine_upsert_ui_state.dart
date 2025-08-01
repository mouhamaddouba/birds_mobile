import '../../model/vaccine.dart';

class VaccineUpsertUiState {
  final bool isLoading;
  final Vaccine vaccine;

  VaccineUpsertUiState({
    required this.isLoading,
    required this.vaccine,
  });

  VaccineUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          vaccine: Vaccine.defaultObj(),
        );

  VaccineUpsertUiState copyWith({
    bool? isLoading,
    Vaccine? vaccine,
  }) =>
      VaccineUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        vaccine: vaccine ?? this.vaccine,
      );
}
