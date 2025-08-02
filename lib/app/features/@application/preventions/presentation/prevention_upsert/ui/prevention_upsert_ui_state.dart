import '../../../models/prevention.dart';

class PreventionUpsertUiState {
  final bool isLoading;
  final Prevention prevention;
  final bool isEditingMode;
  final bool clearEditingMode;

  PreventionUpsertUiState({
    required this.isLoading,
    required this.prevention,
    required this.isEditingMode,
    required this.clearEditingMode,
  });

  PreventionUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          prevention: Prevention.defaultObj(),
          isEditingMode: false,
          clearEditingMode: false,
        );

  PreventionUpsertUiState copyWith({
    bool? isLoading,
    Prevention? prevention,
    bool? isEditingMode,
    bool? clearEditingMode,
  }) =>
      PreventionUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        prevention: prevention ?? this.prevention,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        clearEditingMode: clearEditingMode ?? this.clearEditingMode,
      );
}
