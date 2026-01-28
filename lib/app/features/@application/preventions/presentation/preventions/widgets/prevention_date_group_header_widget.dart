import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_list_tile_widget.dart';

class PreventionDateGroupHeaderWidget extends ConsumerWidget {
  final String administeredDate;
  final int count;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Widget? children;

  const PreventionDateGroupHeaderWidget({
    super.key,
    required this.administeredDate,
    required this.count,
    required this.isExpanded,
    required this.onToggle,
    this.children,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppListTileWidget(
      isExpandedInitialValue: isExpanded,
      isSingleRow: false,
      onTap: onToggle,
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      background: context.theme.colorScheme.surfaceVariant.withOpacity(0.3),
      radius: AppDimensions.radius12,
      prefix: Container(
        padding: EdgeInsets.all(AppDimensions.marginOrPadding08),
        decoration: BoxDecoration(
          color: context.theme.colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radius08),
        ),
        child: Icon(
          Icons.calendar_today_outlined,
          size: AppDimensions.iconSize20,
          color: context.theme.colorScheme.primary,
        ),
      ),
      title: context.localization.administeredAt,
      titleColor: context.theme.colorScheme.onSurfaceVariant,
      subtitle: administeredDate,
      subtitleColor: context.theme.colorScheme.onSurface,
      suffix: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding12,
          vertical: AppDimensions.marginOrPadding06,
        ),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
        ),
        child: AppTextWidget(
          '$count',
          textStyle: TextStyle(
            color: Colors.green,
            fontSize: AppDimensions.fontSize12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      arrowColor: context.theme.colorScheme.primary,
      content: children,
    );
  }
}
