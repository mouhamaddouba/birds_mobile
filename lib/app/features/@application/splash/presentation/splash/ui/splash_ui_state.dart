class SplashUiState {
  final bool isLoading;

  SplashUiState({
    required this.isLoading,
  });

  SplashUiState.defaultObj()
      : this(
          isLoading: true,
        );

  SplashUiState copyWith({
    bool? isLoading,
  }) =>
      SplashUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
