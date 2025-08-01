import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_back_widget.dart';
import '../../../../../../../global_widgets/app_text_widget.dart';

class VaccineUpsertAppBarView extends StatelessWidget {
  const VaccineUpsertAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Back widget
        const AppBackWidget(),

        // Space
        const SizedBox(
          width: AppDimensions.width16,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.vaccineInfo,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
