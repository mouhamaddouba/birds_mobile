import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';

import '../../../../birds/birds/models/bird.dart';
import '../../../core/values/enums/dashboard_page_enum.dart';

class DashboardUiState {
  final bool isLoading;
  final String currentPageKey;

  final List<ColorModel> colors;
  final List<Marking> marking;
  final List<Bird> bird;
  final List<ParentModel> collections;

  final bool? isEmployee;

  DashboardUiState({
    required this.isLoading,
    required this.currentPageKey,
    required this.colors,
    required this.marking,
    required this.bird,
    required this.collections,
    required this.isEmployee,
  });

  DashboardUiState.defaultObj()
      : this(
          isLoading: true,
          currentPageKey: DashboardPageEnum.birds.key,
          colors: const [],
          marking: const [],
          bird: const [],
          collections: const [],
          isEmployee: null,
        );

  DashboardUiState copyWith({
    bool? isLoading,
    String? currentPageKey,
    List<ColorModel>? colors,
    List<Marking>? marking,
    List<Bird>? bird,
    List<ParentModel>? collections,
    bool? isEmployee,
  }) =>
      DashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        currentPageKey: currentPageKey ?? this.currentPageKey,
        colors: colors ?? this.colors,
        marking: marking ?? this.marking,
        bird: bird ?? this.bird,
        collections: collections ?? this.collections,
        isEmployee: isEmployee ?? this.isEmployee,
      );
}
