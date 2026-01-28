import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_list_tile_widget.dart';

import '../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../models/prevention.dart';

class PreventionGroupHeaderWidget extends ConsumerWidget {
  final PreventionType type;
  final int count;
  final bool isExpanded;
  final VoidCallback onToggle;
  final Widget? children;

  const PreventionGroupHeaderWidget({
    super.key,
    required this.type,
    required this.count,
    required this.isExpanded,
    required this.onToggle,
    this.children,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalization = ref.read(appLocalizationProvider);
    final localeKey = appLocalization.getLocaleKey();
    final locale = localeKey.split('_').first;
    final typeName = type.name[locale] ?? '';

    return AppListTileWidget(
      isExpandedInitialValue: isExpanded,
      isSingleRow: false,
      onTap: onToggle,
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      background: context.theme.colorScheme.primaryContainer.withOpacity(0.3),
      radius: AppDimensions.radius12,
      titleWidget: AppTextWidget(
        typeName,
        textStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: AppDimensions.fontSize18,
          color: context.theme.colorScheme.primary,
        ),
      ),
      suffix: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding14,
          vertical: AppDimensions.marginOrPadding08,
        ),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
        ),
        child: AppTextWidget(
          '$count',
          textStyle: TextStyle(
            color: Colors.white,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      arrowColor: context.theme.colorScheme.primary,
      content: children,
    );
  }
}
