import '../../../../@application/birds/birds/models/bird.dart';

class BirdViewModel {
  final Bird data;
  final bool isSelected;

  BirdViewModel({
    required this.data,
    required this.isSelected,
  });

  BirdViewModel copyWith({
    Bird? data,
    bool? isSelected,
  }) =>
      BirdViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
