import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';

class BirdUpsertUiState {
  final bool isLoading;
  final ColorModel? colors;
  final MarkingModel? marking;

  BirdUpsertUiState({
    required this.isLoading,
    required this.colors,
    required this.marking,
  });

  BirdUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          colors: null,
          marking: null,
        );

  BirdUpsertUiState copyWith({
    bool? isLoading,
    ColorModel? colors,
    MarkingModel? marking,
  }) =>
      BirdUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        colors: colors ?? this.colors,
        marking: marking ?? this.marking,
      );
}
