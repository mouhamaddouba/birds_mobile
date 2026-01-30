import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';

class BirdsUiState {
  final bool isLoading;
  final int page;
  final String search;
  final String sex;
  final String status;
  final int? colorId;
  final int? year;
  final bool isFoster;
  final bool showBirds;
  final int? markingId;
  final List<BirdViewModel> viewModels;
  final BirdViewModel? birdOfTheDay;
  final bool isLoadingMore;
  final bool hasMore;

  BirdsUiState({
    required this.isLoading,
    required this.page,
    required this.search,
    required this.sex,
    required this.status,
    required this.colorId,
    required this.year,
    required this.isFoster,
    required this.showBirds,
    required this.markingId,
    required this.viewModels,
    this.birdOfTheDay,
    required this.isLoadingMore,
    required this.hasMore,
  });

  BirdsUiState.defaultObj()
      : this(
          isLoading: false,
          page: 1,
          search: '',
          sex: '',
          status: '',
          colorId: null,
          year: null,
          isFoster: false,
          showBirds: false,
          markingId: null,
          viewModels: [],
          birdOfTheDay: null,
          isLoadingMore: false,
          hasMore: false,
        );

  BirdsUiState copyWith({
    bool? isLoading,
    int? page,
    String? search,
    String? sex,
    String? status,
    int? colorId,
    bool clearColorId = false,
    int? year,
    bool clearYear = false,
    bool? isFoster,
    bool? showBirds,
    int? markingId,
    bool clearMarkingId = false,
    List<BirdViewModel>? viewModels,
    BirdViewModel? birdOfTheDay,
    bool clearBirdOfTheDay = false,
    bool? isLoadingMore,
    bool? hasMore,
  }) =>
      BirdsUiState(
        isLoading: isLoading ?? this.isLoading,
        page: page ?? this.page,
        search: search ?? this.search,
        sex: sex ?? this.sex,
        status: status ?? this.status,
        colorId: clearColorId ? null : (colorId ?? this.colorId),
        year: clearYear ? null : (year ?? this.year),
        isFoster: isFoster ?? this.isFoster,
        showBirds: showBirds ?? this.showBirds,
        markingId: clearMarkingId ? null : (markingId ?? this.markingId),
        viewModels: viewModels ?? this.viewModels,
        birdOfTheDay: clearBirdOfTheDay ? null : (birdOfTheDay ?? this.birdOfTheDay),
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
      );
}
