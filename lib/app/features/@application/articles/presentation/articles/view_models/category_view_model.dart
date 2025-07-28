
import '../../../model/category.dart';

class CategoryViewModel {
  final Category data;
  final bool isSelected;

  CategoryViewModel({
    required this.data,
    required this.isSelected,
  });


  CategoryViewModel copyWith({
    Category? data,
    bool? isSelected,
  }) =>
      CategoryViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
