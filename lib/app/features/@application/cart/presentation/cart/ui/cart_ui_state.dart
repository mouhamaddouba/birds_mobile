import '../../../../products/presentation/products/view_models/product_view_model.dart';

class CartUiState {
  final bool isLoading;
  final String search;
  final int? markingId;
  final int? colorId;
  final List<ProductViewModel> viewModels;

  CartUiState({
    required this.isLoading,
    required this.search,
    required this.markingId,
    required this.colorId,
    required this.viewModels,
  });

  CartUiState.defaultObj()
      : this(
          isLoading: true,
          search: '',
          markingId: null,
          colorId: null,
          viewModels: [],
        );

  CartUiState copyWith({
    bool? isLoading,
    String? search,
    int? markingId,
    bool clearBranchId = false,
    int? colorId,
    bool clearRepoId = false,
    List<ProductViewModel>? viewModels,
  }) =>
      CartUiState(
        isLoading: isLoading ?? this.isLoading,
        search: search ?? this.search,
        markingId: clearBranchId ? null : markingId ?? this.markingId,
        colorId: clearRepoId ? null : colorId ?? this.colorId,
        viewModels: viewModels ?? this.viewModels,
      );
}
