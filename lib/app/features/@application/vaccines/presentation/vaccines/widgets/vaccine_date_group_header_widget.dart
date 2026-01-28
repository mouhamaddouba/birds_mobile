import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class VaccineDateGroupHeaderWidget extends ConsumerWidget {
  final String administeredDate;
  final int count;

  const VaccineDateGroupHeaderWidget({
    super.key,
    required this.administeredDate,
    required this.count,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      padding: EdgeInsets.all(AppDimensions.marginOrPadding12),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.tertiary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        border: Border.all(
          color: context.theme.colorScheme.tertiary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Syringe icon
          Container(
            padding: EdgeInsets.all(AppDimensions.marginOrPadding08),
            decoration: BoxDecoration(
              color: context.theme.colorScheme.tertiary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius08),
            ),
            child: Icon(
              Icons.auto_fix_high_outlined,
              size: AppDimensions.iconSize20,
              color: context.theme.colorScheme.tertiary,
            ),
          ),
          SizedBox(width: AppDimensions.marginOrPadding12),

          // Date text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextWidget(
                  'Administered',
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: AppDimensions.fontSize14,
                    color: context.theme.colorScheme.onTertiary.withOpacity(0.7),
                  ),
                ),
                AppTextWidget(
                  administeredDate,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: AppDimensions.fontSize16,
                    color: context.theme.colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),

          // Count badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding12,
              vertical: AppDimensions.marginOrPadding06,
            ),
            decoration: BoxDecoration(
              color: context.theme.colorScheme.tertiary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radius16),
            ),
            child: AppTextWidget(
              '$count items',
              textStyle: TextStyle(
                color: context.theme.colorScheme.onTertiary,
                fontSize: AppDimensions.fontSize12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
