import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class BirdsSheetHeaderView extends ConsumerWidget {
  final String? title;

  const BirdsSheetHeaderView({
    super.key,
    this.title,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: AppDimensions.marginOrPadding10),
      child: AppTextWidget(
        title ?? context.localization.theBirds,
        textAlign: TextAlign.start,
        fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
        textColor: context.theme.textTheme.headlineSmall!.color,
        fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
      ),
    );
  }
}
