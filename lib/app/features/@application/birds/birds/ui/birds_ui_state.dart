class BirdsUiState {
  final bool isLoading;

  BirdsUiState({
    required this.isLoading,
  });

  BirdsUiState.defaultObj()
      : this(
          isLoading: true,
        );

  BirdsUiState copyWith({
    bool? isLoading,
  }) =>
      BirdsUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
