import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/features/@application/pedigree/domain/models/pedigree_node.dart';
import 'package:go_router/go_router.dart';

class PedigreeNodeWidget extends StatelessWidget {
  final PedigreeNode node;

  const PedigreeNodeWidget({
    super.key,
    required this.node,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colors based on sex
    final sex = node.sex.toLowerCase();
    final isMale = sex == 'cock' || sex == 'male' || sex == 'm' || node.sex.contains('ذكر');
    final themeColor = isMale ? const Color(0xFF007BFF) : const Color(0xFFE91E63);
    final locale = Localizations.localeOf(context).languageCode;

    // Localized Sex Text
    final sexText = isMale ? context.localization.cock : context.localization.hen;

    // Localized Color Text
    final colorText = node.colorNameMap?[locale] ?? node.colorNameMap?['en'] ?? node.color;

    return InkWell(
      onTap: () {
        context.pushNamed(
          AppRouterEnum.upsertBird.name,
          extra: {
            AppRouterKeys.id: node.id,
            AppRouterKeys.isFoster: false,
          },
        );
      },
      borderRadius: BorderRadius.circular(AppDimensions.radius12),
      child: Container(
        width: 140,
        height: 110,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.marginOrPadding12,
          horizontal: AppDimensions.marginOrPadding08,
        ),
        decoration: BoxDecoration(
          color: themeColor.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          border: Border.all(color: themeColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ring Number
            AppTextWidget(
              node.ringNumber,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w800,
              textAlign: TextAlign.center,
              maxLines: 1,
            ),
            const Gap(AppDimensions.marginOrPadding08),

            // Sex Badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.marginOrPadding12,
                vertical: AppDimensions.marginOrPadding02,
              ),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(AppDimensions.radius20),
              ),
              child: AppTextWidget(
                sexText,
                fontSize: AppDimensions.fontSize12,
                fontWeight: FontWeight.w600,
                textColor: Colors.white,
              ),
            ),
            const Gap(AppDimensions.marginOrPadding08),

            // Year
            AppTextWidget(
              node.hatchYear.toString(),
              fontSize: AppDimensions.fontSize14,
              textColor: AppColors.black04,
              fontWeight: FontWeight.w500,
            ),

            // Color
            if (colorText.isNotEmpty) ...[
              const Gap(AppDimensions.marginOrPadding04),
              AppTextWidget(
                colorText,
                fontSize: AppDimensions.fontSize12,
                textColor: AppColors.black03,
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
