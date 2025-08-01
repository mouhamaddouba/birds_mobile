class PreventionsUiState {
  final bool isLoading;

  PreventionsUiState({
    required this.isLoading,
  });

  PreventionsUiState.defaultObj()
      : this(
          isLoading: true,
        );

  PreventionsUiState copyWith({
    bool? isLoading,
  }) =>
      PreventionsUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
