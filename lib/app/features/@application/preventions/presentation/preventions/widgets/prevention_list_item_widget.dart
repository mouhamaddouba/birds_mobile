import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:birds_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_list_tile_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';

import '../../../models/prevention.dart';

class PreventionListItemWidget extends ConsumerWidget {
  final Prevention prevention;

  const PreventionListItemWidget({
    super.key,
    required this.prevention,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    final birdRingNumber = prevention.bird?.ringNumber ?? context.localization.unknownBird;
    final preventionTypeName = prevention.preventionType?.name[locale] ?? context.localization.unknownPreventionType;
    final nextDueDate = prevention.nextDueDate?.toIso8601String().toDate(
              formatType: DateTimeTypeEnum.dateFormat06,
            ) ??
        context.localization.notSet;

    return AppRippleWidget(
      onTap: () {},
      child: AppListTileWidget(
        title: '$preventionTypeName - $birdRingNumber',
        subtitle: '${context.localization.nextDueDate}: $nextDueDate',
      ),
    );
  }
}
