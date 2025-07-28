import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../core/values/app_dimensions.dart';

class ArticlesAppBarView extends ConsumerWidget {
  const ArticlesAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      children: [
        // Title
        AppTextWidget(
          context.localization.articles,
          textColor: context.theme.colorScheme.primary,
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w700,
        ),
      ],
    );
  }
}
