import 'package:bird_matching_app/app/features/@application/birds/birds/models/bird.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';

class BirdUpsertUiState {
  final bool isLoading;
  final int? id;
  final ColorModel? colors;
  final MarkingModel? marking;
  final Bird bird;
  final bool isEditingMode;

  BirdUpsertUiState({
    required this.isLoading,
    required this.id,
    required this.colors,
    required this.marking,
    required this.bird,
    required this.isEditingMode,
  });

  BirdUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          id: null,
          colors: null,
          marking: null,
          bird: Bird.defaultObj,
          isEditingMode: false,
        );

  BirdUpsertUiState copyWith({
    bool? isLoading,
    int? id,
    ColorModel? colors,
    MarkingModel? marking,
    Bird? bird,
    bool? isEditingMode,
  }) =>
      BirdUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        id: id ?? this.id,
        colors: colors ?? this.colors,
        marking: marking ?? this.marking,
        bird: bird ?? this.bird,
        isEditingMode: isEditingMode ?? this.isEditingMode,
      );
}
