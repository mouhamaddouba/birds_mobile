class AppPrivacyUiState {
  final bool isLoading;

  AppPrivacyUiState({
    required this.isLoading,
  });

  AppPrivacyUiState.defaultObj()
      : this(
          isLoading: true,
        );

  AppPrivacyUiState copyWith({
    bool? isLoading,
  }) =>
      AppPrivacyUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
