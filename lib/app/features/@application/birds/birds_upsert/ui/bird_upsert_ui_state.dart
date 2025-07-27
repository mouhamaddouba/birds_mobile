import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';

import '../../../dashboard/presentation/dashboard/models/parent/parent_model.dart';

class BirdUpsertUiState {
  final bool isLoading;
  final ColorModel? colors;
  final MarkingModel? marking;
  final Bird bird;

  BirdUpsertUiState({
    required this.isLoading,
    required this.colors,
    required this.marking,
    required this.bird,
  });

  BirdUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          colors: null,
          marking: null,
          bird: Bird.defaultObj(),
        );

  BirdUpsertUiState copyWith({
    bool? isLoading,
    ColorModel? colors,
    MarkingModel? marking,
    Bird? bird,
  }) =>
      BirdUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        colors: colors ?? this.colors,
        marking: marking ?? this.marking,
        bird: bird ?? this.bird,
      );
}
