import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class VaccineNextDueGroupHeaderWidget extends ConsumerWidget {
  final String? nextDueDate;
  final String? nextDueDateTime;
  final int count;

  const VaccineNextDueGroupHeaderWidget({
    super.key,
    required this.nextDueDate,
    required this.nextDueDateTime,
    required this.count,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayDate = nextDueDate ?? nextDueDateTime ?? 'No date set';
    final isOverdue = _isOverdue(nextDueDate);

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding06,
      ),
      padding: EdgeInsets.all(AppDimensions.marginOrPadding10),
      decoration: BoxDecoration(
        color: isOverdue ? context.theme.colorScheme.error.withOpacity(0.1) : context.theme.colorScheme.tertiary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius10),
        border: Border.all(
          color: isOverdue ? context.theme.colorScheme.error.withOpacity(0.3) : context.theme.colorScheme.tertiary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Shield icon
          Container(
            padding: EdgeInsets.all(AppDimensions.marginOrPadding06),
            decoration: BoxDecoration(
              color: isOverdue ? context.theme.colorScheme.error.withOpacity(0.2) : context.theme.colorScheme.tertiary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radius06),
            ),
            child: Icon(
              isOverdue ? Icons.warning_amber_outlined : Icons.shield_outlined,
              size: AppDimensions.iconSize18,
              color: isOverdue ? context.theme.colorScheme.error : context.theme.colorScheme.tertiary,
            ),
          ),
          SizedBox(width: AppDimensions.marginOrPadding10),

          // Date info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextWidget(
                  'Next Due',
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: AppDimensions.fontSize12,
                    color: isOverdue ? context.theme.colorScheme.error : context.theme.colorScheme.tertiary,
                  ),
                ),
                AppTextWidget(
                  displayDate,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: AppDimensions.fontSize14,
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),

          // Count badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding10,
              vertical: AppDimensions.marginOrPadding04,
            ),
            decoration: BoxDecoration(
              color: isOverdue ? context.theme.colorScheme.error.withOpacity(0.2) : context.theme.colorScheme.tertiary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radius14),
            ),
            child: AppTextWidget(
              '$count items',
              textStyle: TextStyle(
                color: isOverdue ? context.theme.colorScheme.error : context.theme.colorScheme.tertiary,
                fontSize: AppDimensions.fontSize10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isOverdue(String? dateString) {
    if (dateString == null || dateString.isEmpty) return false;
    try {
      final date = DateTime.parse(dateString);
      return date.isBefore(DateTime.now());
    } catch (e) {
      return false;
    }
  }
}
