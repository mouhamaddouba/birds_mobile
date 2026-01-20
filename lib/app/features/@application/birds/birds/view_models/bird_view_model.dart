import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class BirdViewModel {
  final Bird bird;

  BirdViewModel({
    required this.bird,
  });

  BirdViewModel copyWith({
    Bird? bird,
  }) =>
      BirdViewModel(
        bird: bird ?? this.bird,
      );
}
