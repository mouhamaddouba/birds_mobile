import '../../../models/prevention.dart';

class PreventionUpsertUiState {
  final bool isLoading;
  final Prevention prevention;
  final bool isEditingMode;
  final bool clearEditingMode;
  final List<PreventionType> preventionTypes;
  final List<int> birdIds;

  PreventionUpsertUiState({
    required this.isLoading,
    required this.prevention,
    required this.isEditingMode,
    required this.clearEditingMode,
    required this.preventionTypes,
    required this.birdIds,
  });

  PreventionUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          prevention: Prevention.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
          preventionTypes: [],
          birdIds: [],
        );

  PreventionUpsertUiState copyWith({
    bool? isLoading,
    Prevention? prevention,
    bool? isEditingMode,
    bool? clearEditingMode,
    List<PreventionType>? preventionTypes,
    List<int>? birdIds,
  }) =>
      PreventionUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        prevention: prevention ?? this.prevention,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
        preventionTypes: preventionTypes ?? this.preventionTypes,
        birdIds: birdIds ?? this.birdIds,
      );
}
