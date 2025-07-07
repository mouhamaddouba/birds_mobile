import 'package:bird_matching_app/app/features/@application/products/presentation/products/view_models/product_view_model.dart';

class ProductsUiState {
  final bool isLoading;
  final String search;
  final int? repoId;
  final int? typeId;
  final List<ProductViewModel> viewModels;

  ProductsUiState({
    required this.isLoading,
    required this.search,
    required this.repoId,
    required this.typeId,
    required this.viewModels,
  });

  ProductsUiState.defaultObj()
      : this(
          isLoading: true,
          search: '',
          repoId: null,
          typeId: null,
          viewModels: [],
        );

  ProductsUiState copyWith({
    bool? isLoading,
    String? search,
    int? repoId,
    int? typeId,
    List<ProductViewModel>? viewModels,
  }) =>
      ProductsUiState(
        isLoading: isLoading ?? this.isLoading,
        search: search ?? this.search,
        repoId: repoId ?? this.repoId,
        typeId: typeId ?? this.typeId,
        viewModels: viewModels ?? this.viewModels,
      );
}
