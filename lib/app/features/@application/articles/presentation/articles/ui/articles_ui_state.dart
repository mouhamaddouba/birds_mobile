import 'package:bird_matching_app/app/core/network_response/network_response.dart';

import '../../../model/category.dart';
import '../view_models/article_view_model.dart';
import '../view_models/category_view_model.dart';

class ArticlesUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final List<ArticleViewModel> viewModels;
  final List<CategoryViewModel>? categoriesViewModels;
  final Category categorySelect;
  final String search;
  final bool withDeleted;

  ArticlesUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.viewModels,
    required this.categoriesViewModels,
    required this.categorySelect,
    required this.search,
    required this.withDeleted,
  });

  ArticlesUiState.defaultObj()
      : this(
          isLoading: true,
          isPaging: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          viewModels: [],
          categoriesViewModels: [],
          categorySelect: Category.defaultObj(),
          search: '',
          withDeleted: false,
        );

  ArticlesUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    List<ArticleViewModel>? viewModels,
    List<CategoryViewModel>? categoriesViewModels,
    Category? categorySelect,
    String? search,
    bool? withDeleted,
  }) =>
      ArticlesUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        viewModels: viewModels ?? this.viewModels,
        categoriesViewModels: categoriesViewModels ?? this.categoriesViewModels,
        categorySelect: categorySelect ?? this.categorySelect,
        search: search ?? this.search,
        withDeleted: withDeleted ?? this.withDeleted,
      );
}
