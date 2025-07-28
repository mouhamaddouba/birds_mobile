import '../../../model/artical.dart';

class ArticleDetailsUiState {
  final bool isLoading;
  final Article article;
  final int id;

  ArticleDetailsUiState({
    required this.isLoading,
    required this.article,
    required this.id,
  });

  ArticleDetailsUiState.defaultObj()
      : this(
          isLoading: true,
          id: 0,
          article: Article.defaultObj(),
        );

  ArticleDetailsUiState copyWith({
    bool? isLoading,
    Article? article,
    int? id,
  }) =>
      ArticleDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        article: article ?? this.article,
        id: id ?? this.id,
      );
}
