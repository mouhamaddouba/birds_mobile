import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AppYearWidget extends StatelessWidget {
  final int? value;
  final ValueChanged<int?> onChanged;
  final int yearsCount;
  final String? label;
  final bool isEnabled;

  const AppYearWidget({
    super.key,
    required this.onChanged,
    this.value,
    this.yearsCount = 20,
    this.label,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final years = _getYears();

    return AppDropDownWidget<int>(
      isEnabled: isEnabled,
      items: years,
      value: value,
      builder: (context, index) {
        return AppTextWidget(
          '${years[index]}',
          withBackground: true,
          backgroundVerticalPadding: AppDimensions.marginOrPadding10,
        );
      },
      selectedItem: AppTextWidget(
        value?.toString() ?? label ?? context.localization.allYears,
        textColor: context.theme.colorScheme.onSurface,
        withBackground: true,
        backgroundColor: context.theme.cardColor,
        suffix: AppIconWidget(
          iconData: Icons.arrow_drop_down_rounded,
          color: context.theme.colorScheme.onSurface,
        ),
      ),
      onChanged: onChanged,
    );
  }

  List<int> _getYears() {
    final currentYear = DateTime.now().year;
    return List.generate(
      yearsCount,
      (index) => currentYear - index,
    );
  }
}
