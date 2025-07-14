import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BirdButtonWidget extends StatelessWidget {
  const BirdButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          /// Bird Button edit
          AppButtonWidget(
            text: 'تعديل'.hardcoded,
            onPressed: () {},
            isGradient: false,
            width: AppDimensions.width70,
            height: AppDimensions.height36,
          ),

          /// Space
          Gap(AppDimensions.marginOrPadding08),

          /// Bird Button delete
          AppButtonWidget(
            text: 'حذف'.hardcoded,
            onPressed: () {},
            isGradient: false,
            width: AppDimensions.width70,
            height: AppDimensions.height36,
            color: AppColors.required,
          ),
        ],
      ),
    );
  }
}
