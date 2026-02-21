import 'package:birds_mobile/app/features/@application/pedigree/domain/models/pedigree_data_response.dart';

class PedigreeDetailsUiState {
  final bool isLoading;
  final int generations;
  final PedigreeDataResponse? pedigreeData;

  PedigreeDetailsUiState({
    required this.isLoading,
    required this.generations,
    this.pedigreeData,
  });

  PedigreeDetailsUiState.defaultObj()
      : this(
          isLoading: false,
          generations: 3,
          pedigreeData: null,
        );

  PedigreeDetailsUiState copyWith({
    bool? isLoading,
    int? generations,
    PedigreeDataResponse? pedigreeData,
  }) =>
      PedigreeDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        generations: generations ?? this.generations,
        pedigreeData: pedigreeData ?? this.pedigreeData,
      );
}
