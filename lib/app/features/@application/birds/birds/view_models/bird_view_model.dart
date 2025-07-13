import 'package:bird_matching_app/app/features/@application/birds/birds/models/bird.dart';

class BirdViewModel {
  final BirdModel bird;

  BirdViewModel({
    required this.bird,
  });

  BirdViewModel copyWith({
    BirdModel? bird,
  }) =>
      BirdViewModel(
        bird: bird ?? this.bird,
      );
}
