import '../../birds/models/bird.dart';

class MarkingViewModel {
  final Marking data;
  final bool isSelected;

  MarkingViewModel({
    required this.data,
    required this.isSelected,
  });

  MarkingViewModel copyWith({
    Marking? data,
    bool? isSelected,
  }) =>
      MarkingViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
