import '../../../dashboard/presentation/dashboard/models/color/color_model.dart';

class ColorViewModel {
  final ColorModel data;
  final bool isSelected;

  ColorViewModel({
    required this.data,
    required this.isSelected,
  });

  ColorViewModel copyWith({
    ColorModel? data,
    bool? isSelected,
  }) =>
      ColorViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
