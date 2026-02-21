import '../../../domain/entities/breeding.dart';

class BreedingViewModel {
  final Breeding data;

  BreedingViewModel({
    required this.data,
  });

  String get pairId => data.id.toString();

  factory BreedingViewModel.defaultObj() => BreedingViewModel(
        data: Breeding.defaultObj(),
      );
}
