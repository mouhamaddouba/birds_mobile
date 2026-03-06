import 'dart:io';

import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';

class BirdUpsertUiState {
  final bool isLoading;
  final int? id;
  final ColorModel? colors;
  final Marking? marking;
  final Bird bird;
  final List<File> imagesToUpload;
  final List<int> deletedImagesIds;
  final bool isEditingMode;
  final bool isFoster;
  final bool isSaving;
  final int? primaryImageIndex;

  BirdUpsertUiState({
    required this.isLoading,
    required this.id,
    required this.colors,
    required this.marking,
    required this.bird,
    required this.imagesToUpload,
    required this.deletedImagesIds,
    required this.isEditingMode,
    required this.isFoster,
    required this.isSaving,
    required this.primaryImageIndex,
  });

  BirdUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          id: null,
          colors: null,
          marking: null,
          bird: Bird.defaultObj(),
          imagesToUpload: [],
          deletedImagesIds: [],
          isEditingMode: false,
          isFoster: false,
          isSaving: false,
          primaryImageIndex: null,
        );

  BirdUpsertUiState copyWith({
    bool? isLoading,
    int? id,
    ColorModel? colors,
    Marking? marking,
    Bird? bird,
    List<File>? imagesToUpload,
    List<int>? deletedImagesIds,
    bool? isEditingMode,
    bool? isFoster,
    bool? isSaving,
    int? primaryImageIndex,
  }) =>
      BirdUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        id: id ?? this.id,
        colors: colors ?? this.colors,
        marking: marking ?? this.marking,
        bird: bird ?? this.bird,
        imagesToUpload: imagesToUpload ?? this.imagesToUpload,
        deletedImagesIds: deletedImagesIds ?? this.deletedImagesIds,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        isFoster: isFoster ?? this.isFoster,
        isSaving: isSaving ?? this.isSaving,
        primaryImageIndex: primaryImageIndex ?? this.primaryImageIndex,
      );
}
