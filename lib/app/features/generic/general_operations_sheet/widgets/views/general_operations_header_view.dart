import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class GeneralOperationsHeaderView extends StatelessWidget {
  const GeneralOperationsHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Expanded(
          child: AppTextWidget(
            'chooseAnOperation',
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w500,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),
        ),
      ],
    );
  }
}
