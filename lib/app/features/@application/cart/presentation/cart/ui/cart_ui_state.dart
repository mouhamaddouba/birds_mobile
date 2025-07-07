import '../../../../products/presentation/products/view_models/product_view_model.dart';

class CartUiState {
  final bool isLoading;
  final String search;
  final int? branchId;
  final int? repoId;
  final List<ProductViewModel> viewModels;

  CartUiState({
    required this.isLoading,
    required this.search,
    required this.branchId,
    required this.repoId,
    required this.viewModels,
  });

  CartUiState.defaultObj()
      : this(
          isLoading: true,
          search: '',
          branchId: null,
          repoId: null,
          viewModels: [],
        );

  CartUiState copyWith({
    bool? isLoading,
    String? search,
    int? branchId,
    bool clearBranchId = false,
    int? repoId,
    bool clearRepoId = false,
    List<ProductViewModel>? viewModels,
  }) =>
      CartUiState(
        isLoading: isLoading ?? this.isLoading,
        search: search ?? this.search,
        branchId: clearBranchId ? null : branchId ?? this.branchId,
        repoId: clearRepoId ? null : repoId ?? this.repoId,
        viewModels: viewModels ?? this.viewModels,
      );
}
