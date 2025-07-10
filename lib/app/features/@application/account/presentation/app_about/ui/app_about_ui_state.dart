class AppAboutUiState {
  final bool isLoading;

  AppAboutUiState({
    required this.isLoading,
  });

  AppAboutUiState.defaultObj()
      : this(
          isLoading: true,
        );

  AppAboutUiState copyWith({
    bool? isLoading,
  }) =>
      AppAboutUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
