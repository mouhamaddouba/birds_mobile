class AccountUiState {
  final bool isLoading;

  AccountUiState({
    required this.isLoading,
  });

  AccountUiState.defaultObj()
      : this(
          isLoading: true,
        );

  AccountUiState copyWith({
    bool? isLoading,
  }) =>
      AccountUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
