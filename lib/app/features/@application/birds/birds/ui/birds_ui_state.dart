import 'package:bird_matching_app/app/features/@application/birds/birds/view_models/bird_view_model.dart';

class BirdsUiState {
  final bool isLoading;
  final int perPage;
  final String search;
  final String sex;
  final String status;
  final int? colorId;
  final int? hatchYear;
  final bool isFoster;
  final bool showFoster;
  final bool showBirds;
  final int? markingId;
  final List<BirdViewModel> viewModels;

  BirdsUiState({
    required this.isLoading,
    required this.perPage,
    required this.search,
    required this.sex,
    required this.status,
    required this.colorId,
    required this.hatchYear,
    required this.isFoster,
    required this.showFoster,
    required this.showBirds,
    required this.markingId,
    required this.viewModels,
  });

  BirdsUiState.defaultObj()
      : this(
          isLoading: true,
          perPage: 15,
          search: '',
          sex: '',
          status: '',
          colorId: null,
          hatchYear: null,
          isFoster: false,
          showFoster: false,
          showBirds: false,
          markingId: null,
          viewModels: [],
        );

  BirdsUiState copyWith({
    bool? isLoading,
    int? perPage,
    String? search,
    String? sex,
    String? status,
    int? colorId,
    int? hatchYear,
    bool? isFoster,
    bool? showFoster,
    bool? showBirds,
    int? markingId,
    List<BirdViewModel>? viewModels,
  }) =>
      BirdsUiState(
        isLoading: isLoading ?? this.isLoading,
        perPage: perPage ?? this.perPage,
        search: search ?? this.search,
        sex: sex ?? this.sex,
        status: status ?? this.status,
        hatchYear: hatchYear ?? this.hatchYear,
        isFoster: isFoster ?? this.isFoster,
        showFoster: showFoster ?? this.showFoster,
        showBirds: showBirds ?? this.showBirds,
        colorId: colorId ?? this.colorId,
        markingId: markingId ?? this.markingId,
        viewModels: viewModels ?? this.viewModels,
      );
}
