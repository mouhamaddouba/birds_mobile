import '../../birds/models/bird.dart';

class PatternViewModel {
  final Pattern data;
  final bool isSelected;

  PatternViewModel({
    required this.data,
    required this.isSelected,
  });

  PatternViewModel copyWith({
    Pattern? data,
    bool? isSelected,
  }) =>
      PatternViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
