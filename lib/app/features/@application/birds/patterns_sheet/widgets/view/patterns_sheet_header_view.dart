import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class PatternsSheetHeaderView extends ConsumerWidget {
  final String? title;

  const PatternsSheetHeaderView({
    super.key,
    this.title,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        top: AppDimensions.marginOrPadding10,
      ),
      child: AppTextWidget(
        title ?? context.localization.thePatterns,
        textAlign: TextAlign.start,
        fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
        textColor: context.theme.textTheme.headlineSmall!.color,
        fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
      ),
    );
  }
}
