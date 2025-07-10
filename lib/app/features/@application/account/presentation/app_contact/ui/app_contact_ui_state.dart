class AppContactUiState {
  final bool isLoading;
  final String message;

  AppContactUiState({
    required this.isLoading,
    required this.message,
  });

  AppContactUiState.defaultObj()
      : this(
          isLoading: true,
          message: '',
        );

  AppContactUiState copyWith({
    bool? isLoading,
    String? message,
  }) =>
      AppContactUiState(
        isLoading: isLoading ?? this.isLoading,
        message: message ?? this.message,
      );
}
