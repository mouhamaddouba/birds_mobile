import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/routing/birds_routing.dart';
import 'package:birds_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'breeding_upsert_egg_section_view.dart';
import '../../../../breeding_list/routing/breeding_routing.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertEggsTableView extends ConsumerWidget {
  const BreedingUpsertEggsTableView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final breeding = ref.watch(breedingUpsertControllerProvider.select((value) => value.breeding));

    final hasNoEggs = breeding.firstEggDate == null &&
        breeding.secondEggDate == null &&
        breeding.firstEggFosterId == null &&
        breeding.secondEggFosterId == null &&
        breeding.firstEggHatchDate == null &&
        breeding.secondEggHatchDate == null;

    if (hasNoEggs) {
      return const SizedBox.shrink();
    }

    final firstEggDateStr = breeding.firstEggDate?.split('T').first ?? '-';
    final secondEggDateStr = breeding.secondEggDate?.split('T').first ?? '-';
    final firstEggHatchStr = breeding.firstEggHatchDate?.split('T').first ?? '-';
    final secondEggHatchStr = breeding.secondEggHatchDate?.split('T').first ?? '-';
    final fosterBirds = ref.watch(breedingUpsertControllerProvider.select((value) => value.fosterBirds));

    Bird? getFoster(int? id, Bird? fallback) {
      if (id == null) return null;
      return fosterBirds.firstWhereOrNull((b) => b.id == id) ?? fallback;
    }

    final firstEggFoster = getFoster(breeding.firstEggFosterId, breeding.firstEggFoster);
    final secondEggFoster = getFoster(breeding.secondEggFosterId, breeding.secondEggFoster);

    final firstEggFosterStr = firstEggFoster?.ringNumber ?? '-';
    final secondEggFosterStr = secondEggFoster?.ringNumber ?? '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(AppDimensions.marginOrPadding20),
        AppTextWidget(
          context.localization.eggs,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.bold,
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
        const Gap(AppDimensions.marginOrPadding12),
        Column(
          children: [
            _buildEggCard(
              context,
              eggLabel: context.localization.firstEgg,
              dateStr: firstEggDateStr,
              fosterStr: firstEggFosterStr,
              hatchStr: firstEggHatchStr,
              showAddYoungster: breeding.youngster1 == null && breeding.id != 0,
            ),
            const Gap(AppDimensions.marginOrPadding12),
            _buildEggCard(
              context,
              eggLabel: context.localization.secondEgg,
              dateStr: secondEggDateStr,
              fosterStr: secondEggFosterStr,
              hatchStr: secondEggHatchStr,
              showAddYoungster: breeding.youngster2 == null && breeding.id != 0,
            ),
          ],
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }

  Widget _buildEggCard(
    BuildContext context, {
    required String eggLabel,
    required String dateStr,
    required String fosterStr,
    required String hatchStr,
    required bool showAddYoungster,
  }) {
    return AppContainerWidget(
      borderRadius: AppDimensions.radius16,
      border: Border.all(
        color: context.theme.dividerColor.withValues(alpha: 0.1),
      ),
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
      color: context.theme.cardColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.marginOrPadding08),
                decoration: BoxDecoration(
                  color: context.theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
                child: Icon(
                  Icons.egg_outlined,
                  color: context.theme.colorScheme.primary,
                  size: 20,
                ),
              ),
              const Gap(AppDimensions.marginOrPadding12),
              Expanded(
                child: AppTextWidget(
                  eggLabel,
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontSize16,
                ),
              ),
              AppButtonWidget(
                text: context.localization.edit,
                onPressed: () => _showEditEggSheet(context, eggLabel == context.localization.firstEgg),
                isBordered: true,
                height: 32.0,
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding12,
                ),
                textColor: context.theme.colorScheme.primary,
                borderColor: context.theme.colorScheme.primary.withValues(alpha: 0.3),
              ),
            ],
          ),
          const Gap(AppDimensions.marginOrPadding16),
          _buildInfoRow(
            context,
            context.localization.eggDate,
            dateStr,
            icon: Icons.calendar_today_rounded,
          ),
          const Gap(AppDimensions.marginOrPadding12),
          _buildInfoRow(
            context,
            context.localization.fosterCage,
            fosterStr,
            icon: Icons.home_rounded,
            valueColor: context.theme.colorScheme.primary,
          ),
          const Gap(AppDimensions.marginOrPadding12),
          _buildInfoRow(
            context,
            context.localization.hatchDate,
            hatchStr,
            icon: Icons.child_care_rounded,
          ),
          if (showAddYoungster) ...[
            const Gap(AppDimensions.marginOrPadding16),
            SizedBox(
              width: double.infinity,
              child: AppButtonWidget(
                text: context.localization.addYoungsterData,
                icon: Icon(
                  Icons.add_circle_outline_rounded,
                  size: 18,
                  color: context.theme.colorScheme.primary,
                ),
                onPressed: () {
                  context.birdsToUpsertBird(
                    id: null,
                    isFoster: false,
                  );
                },
                isBordered: true,
                height: 44.0,
                textColor: context.theme.colorScheme.primary,
                borderColor: context.theme.colorScheme.primary.withValues(alpha: 0.3),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding12,
        vertical: AppDimensions.marginOrPadding10,
      ),
      decoration: BoxDecoration(
        color: AppColors.gray05.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 18.0,
              color: AppColors.onLight200,
            ),
            const Gap(AppDimensions.marginOrPadding12),
          ],
          Expanded(
            flex: 2,
            child: AppTextWidget(
              label,
              textColor: AppColors.onLight200,
              fontSize: AppDimensions.fontSize14,
            ),
          ),
          Expanded(
            flex: 3,
            child: AppTextWidget(
              value,
              fontWeight: FontWeight.bold,
              textColor: valueColor,
              textAlign: TextAlign.end,
              fontSize: AppDimensions.fontSize14,
            ),
          ),
        ],
      ),
    );
  }

  void _showEditEggSheet(BuildContext context, bool isFirstEgg) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final fosterBreedingId = ref.watch(
              breedingUpsertControllerProvider.select(
                (state) => isFirstEgg ? state.firstEggFosterBreedingId : state.secondEggFosterBreedingId,
              ),
            );

            return AppBottomSheetTemplateWidget(
              header: AppTextWidget(
                context.localization.editEggInfo,
                fontSize: AppDimensions.fontSize18,
                fontWeight: FontWeight.bold,
              ),
              action: fosterBreedingId != null && fosterBreedingId != 0
                  ? AppButtonWidget(
                      text: context.localization.update,
                      onPressed: () {
                        context.pop();
                        context.breedingToUpsertBreeding(id: fosterBreedingId);
                      },
                      isBordered: true,
                      height: 32.0,
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: AppDimensions.marginOrPadding12,
                      ),
                      textColor: context.theme.colorScheme.primary,
                      borderColor: context.theme.colorScheme.primary.withValues(alpha: 0.3),
                    )
                  : null,
              content: BreedingUpsertEggSectionView(
                isFirstEgg: isFirstEgg,
              ),
            );
          },
        );
      },
    );
  }
}
