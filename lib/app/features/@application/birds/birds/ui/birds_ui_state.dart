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
  });

  BirdsUiState.defaultObj()
      : this(
          isLoading: true,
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
        );

  BirdsUiState copyWith({
    bool? isLoading,
    int? page,
    String? search,
    String? sex,
    String? status,
    int? colorId,
    int? year,
    bool? isFoster,
    bool? showBirds,
    int? markingId,
    List<BirdViewModel>? viewModels,
    BirdViewModel? birdOfTheDay,
  }) =>
      BirdsUiState(
        isLoading: isLoading ?? this.isLoading,
        page: page ?? this.page,
        search: search ?? this.search,
        sex: sex ?? this.sex,
        status: status ?? this.status,
        year: year ?? this.year,
        isFoster: isFoster ?? this.isFoster,
        showBirds: showBirds ?? this.showBirds,
        colorId: colorId ?? this.colorId,
        markingId: markingId ?? this.markingId,
        viewModels: viewModels ?? this.viewModels,
        birdOfTheDay: birdOfTheDay ?? this.birdOfTheDay,
      );
}
