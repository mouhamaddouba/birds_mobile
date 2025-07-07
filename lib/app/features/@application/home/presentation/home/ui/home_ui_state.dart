class HomeUiState {
  final bool isLoading;

  HomeUiState({
    required this.isLoading,
  });

  HomeUiState.defaultObj()
      : this(
          isLoading: true,
        );

  HomeUiState copyWith({
    bool? isLoading,
  }) =>
      HomeUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
