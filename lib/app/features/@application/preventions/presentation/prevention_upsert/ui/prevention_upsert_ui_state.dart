import '../../../models/prevention.dart';

class PreventionUpsertUiState {
  final bool isLoading;
  final Prevention prevention;
  final bool isEditingMode;
  final bool clearEditingMode;
  final List<PreventionType> preventionTypes;

  PreventionUpsertUiState({
    required this.isLoading,
    required this.prevention,
    required this.isEditingMode,
    required this.clearEditingMode,
    required this.preventionTypes,
  });

  PreventionUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          prevention: Prevention.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
    preventionTypes: [],
        );

  PreventionUpsertUiState copyWith({
    bool? isLoading,
    Prevention? prevention,
    bool? isEditingMode,
    bool? clearEditingMode,
    List<PreventionType>? preventionTypes,
  }) =>
      PreventionUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        prevention: prevention ?? this.prevention,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
        preventionTypes: preventionTypes ?? this.preventionTypes,
      );
}
