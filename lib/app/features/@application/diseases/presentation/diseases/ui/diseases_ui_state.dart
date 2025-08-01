class DiseasesUiState {
  final bool isLoading;

  DiseasesUiState({
    required this.isLoading,
  });

  DiseasesUiState.defaultObj()
      : this(
          isLoading: true,
        );

  DiseasesUiState copyWith({
    bool? isLoading,
  }) =>
      DiseasesUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
