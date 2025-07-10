class ArticleUiState {
  final bool isLoading;

  ArticleUiState({
    required this.isLoading,
  });

  ArticleUiState.defaultObj()
      : this(
          isLoading: true,
        );

  ArticleUiState copyWith({
    bool? isLoading,
  }) =>
      ArticleUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
