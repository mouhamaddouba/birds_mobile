import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../../../l10n/app_localization.dart';
import '../../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../../core/storage/app_storage_provider.dart';
import '../../../../../../../core/values/app_colors.dart';
import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsLanguagesView extends ConsumerWidget {
  const AppSettingsLanguagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppListTileWidget(
      arrowColor: AppColors.black06,
      prefix: AppIconWidget(
        iconData: Icons.language_rounded,
        color: AppColors.black06,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.language,
      titleColor: AppColors.black06,
      isSingleRow: false,
      background: context.theme.scaffoldBackgroundColor,
      content: Column(
        children: [
          // First item
          AppListTileWidget(
            title: context.localization.arabic,
            radius: AppDimensions.radius05,
            titleColor: AppColors.black06,
            isSingleRow: true,
            arrowColor: AppColors.black06,
            prefix: AppIconWidget(
              iconData: MdiIcons.abjadArabic,
              color: AppColors.black06,
              size: AppDimensions.iconSize22,
            ),
            background: context.theme.scaffoldBackgroundColor,
            suffix: Consumer(
              builder: (
                BuildContext context,
                WidgetRef widgetRef,
                Widget? child,
              ) {
                final localeKey = widgetRef
                    .read(
                      appStorageProvider,
                    )
                    .read(
                      key: AppStorageKeys.localeKey,
                      defaultValue: AppLocalization.arabicLocale,
                    );

                return localeKey == AppLocalization.arabicLocale
                    ? AppIconWidget(
                        iconData: Icons.check,
                        color: AppColors.black06,
                        size: AppDimensions.iconSize22,
                      )
                    : const SizedBox.shrink();
              },
            ),
            elevation: AppDimensions.zero,
            onTap: () {
              ref
                  .read(
                    appLocalizationProvider,
                  )
                  .changeLocale(
                    localeKey: AppLocalization.arabicLocale,
                  );
            },
          ),

          // Space
          const SizedBox(
            height: AppDimensions.height10,
          ),

          // Second item
          AppListTileWidget(
            title: context.localization.english,
            radius: AppDimensions.radius05,
            titleColor: AppColors.black06,
            isSingleRow: true,
            prefix: AppIconWidget(
              iconData: MdiIcons.formatLetterCase,
              color: AppColors.black06,
              size: AppDimensions.iconSize22,
            ),
            onTap: () {
              ref
                  .read(
                    appLocalizationProvider,
                  )
                  .changeLocale(
                    localeKey: AppLocalization.englishLocale,
                  );
            },
            background: context.theme.scaffoldBackgroundColor,
            suffix: Consumer(
              builder: (
                BuildContext context,
                WidgetRef widgetRef,
                Widget? child,
              ) {
                final localeKey = widgetRef
                    .read(
                      appStorageProvider,
                    )
                    .read(
                      key: AppStorageKeys.localeKey,
                      defaultValue: AppLocalization.arabicLocale,
                    );

                return localeKey == AppLocalization.englishLocale
                    ? AppIconWidget(
                        iconData: Icons.check,
                        color: AppColors.black06,
                        size: AppDimensions.iconSize22,
                      )
                    : const SizedBox.shrink();
              },
            ),
            elevation: AppDimensions.zero,
          ),
        ],
      ),
    );
  }
}
