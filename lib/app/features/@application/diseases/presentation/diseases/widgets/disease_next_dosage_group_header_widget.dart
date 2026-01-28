import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_list_tile_widget.dart';

class DiseaseNextDosageGroupHeaderWidget extends ConsumerWidget {
  final String? nextDosageDate;
  final String? nextDosageDateTime;
  final int count;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Widget? children;

  const DiseaseNextDosageGroupHeaderWidget({
    super.key,
    required this.nextDosageDate,
    required this.nextDosageDateTime,
    required this.count,
    required this.isExpanded,
    required this.onToggle,
    this.children,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayDate = nextDosageDate ?? nextDosageDateTime ?? 'Not Specified';

    return AppListTileWidget(
      isExpandedInitialValue: isExpanded,
      isSingleRow: false,
      onTap: onToggle,
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding06,
      ),
      background: context.theme.colorScheme.primary.withOpacity(0.1),
      radius: AppDimensions.radius10,
      prefix: Container(
        padding: EdgeInsets.all(AppDimensions.marginOrPadding06),
        decoration: BoxDecoration(
          color: context.theme.colorScheme.primary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppDimensions.radius06),
        ),
        child: Icon(
          Icons.access_time_outlined,
          size: AppDimensions.iconSize18,
          color: context.theme.colorScheme.primary,
        ),
      ),
      title: context.localization.nextDosageDate,
      titleColor: context.theme.colorScheme.primary,
      subtitle: displayDate,
      subtitleColor: context.theme.colorScheme.onSurface,
      suffix: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding10,
          vertical: AppDimensions.marginOrPadding04,
        ),
        decoration: BoxDecoration(
          color: Colors.cyan.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppDimensions.radius14),
        ),
        child: AppTextWidget(
          '$count',
          textStyle: TextStyle(
            color: Colors.cyan,
            fontSize: AppDimensions.fontSize10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      arrowColor: context.theme.colorScheme.primary,
      content: children,
    );
  }
}
