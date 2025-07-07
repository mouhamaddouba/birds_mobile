import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';

import '../core/values/app_fonts.dart';

class AppHtmlWidget extends StatelessWidget {
  final String html;

  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;

  const AppHtmlWidget({
    super.key,
    required this.html,
    this.fontSize,
    this.fontWeight,
    this.textColor,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return HtmlWidget(
      html,
      textStyle: TextStyle(
        fontFamily: AppFonts.family,
        color: textColor ?? context.theme.textTheme.bodyMedium!.color,
        fontSize: fontSize ?? context.theme.textTheme.bodyMedium!.fontSize,
        fontWeight: fontWeight ?? context.theme.textTheme.bodyMedium!.fontWeight,
      ),
    );
  }
}
