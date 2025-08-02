import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_back_widget.dart';

class VaccinesAppBarView extends ConsumerWidget {
  const VaccinesAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final title = context.localization.vaccines;

    return Row(
      children: [
        // Back widget
        const AppBackWidget(),

        // Space
        const SizedBox(
          width: AppDimensions.width16,
        ),

        AppTextWidget(
          title,
          textAlign: TextAlign.start,
          fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
          textColor: context.theme.textTheme.headlineSmall!.color,
          fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
        ),
      ],
    );
  }
}
