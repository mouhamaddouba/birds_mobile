import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';

class PedigreeListUiState {
  final bool isLoading;
  final int page;
  final String search;
  final String sex;
  final int? colorId;
  final int? year;
  final List<BirdViewModel> viewModels;
  final bool isLoadingMore;
  final bool hasMore;

  PedigreeListUiState({
    required this.isLoading,
    required this.page,
    required this.search,
    required this.sex,
    required this.colorId,
    required this.year,
    required this.viewModels,
    required this.isLoadingMore,
    required this.hasMore,
  });

  PedigreeListUiState.defaultObj()
      : this(
          isLoading: false,
          page: 1,
          search: '',
          sex: '',
          colorId: null,
          year: null,
          viewModels: [],
          isLoadingMore: false,
          hasMore: false,
        );

  PedigreeListUiState copyWith({
    bool? isLoading,
    int? page,
    String? search,
    String? sex,
    int? colorId,
    bool clearColorId = false,
    int? year,
    bool clearYear = false,
    List<BirdViewModel>? viewModels,
    bool? isLoadingMore,
    bool? hasMore,
  }) =>
      PedigreeListUiState(
        isLoading: isLoading ?? this.isLoading,
        page: page ?? this.page,
        search: search ?? this.search,
        sex: sex ?? this.sex,
        colorId: clearColorId ? null : (colorId ?? this.colorId),
        year: clearYear ? null : (year ?? this.year),
        viewModels: viewModels ?? this.viewModels,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
      );
}
