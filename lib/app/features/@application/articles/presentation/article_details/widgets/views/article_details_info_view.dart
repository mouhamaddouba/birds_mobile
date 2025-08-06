import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:bird_matching_app/app/global_widgets/app_html_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:bird_matching_app/l10n/providers/is_rtl_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../../l10n/app_localization.dart';
import '../../../../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../../../../core/storage/app_storage.dart';
import '../../../../../../../core/storage/app_storage_provider.dart';
import '../../providers/article_details_controller_provider.dart';

class ArticleDetailsInfoView extends ConsumerWidget {
  const ArticleDetailsInfoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final article = ref.watch(
      articleDetailsControllerProvider.select(
        (value) => value.article,
      ),
    );

    final isRtl = ref.read(
      isRtlProvider,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;


    return SizedBox(
      width: context.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppTextWidget(
            article.title[locale] ?? '',
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleLarge!.color,
            fontWeight: FontWeight.w600,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Created at
          AppTextWidget(
            article.createdAt.toString().toDate(
                  formatType: DateTimeTypeEnum.dateFormat06,
                ),
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleMedium!.color,
            fontWeight: FontWeight.w400,
            textDirection: TextDirection.ltr,
            textAlign: isRtl ? TextAlign.end : TextAlign.start,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Content
          AppHtmlWidget(
            html: article.content[locale] ?? '',
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleMedium!.color,
            fontWeight: FontWeight.w500,
          ),

          const Gap(
            AppDimensions.marginOrPadding20,
          ),
        ],
      ),
    );
  }
}
