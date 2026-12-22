import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';
import 'package:birds_mobile/app/core/motion/app_pressable.dart';
import 'package:birds_mobile/app/features/@application/birds/spotlight/routing/spotlight_routing.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdsAppBarView extends ConsumerWidget {
  const BirdsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    final showBirds = ref.watch(
      birdsControllerProvider.select(
        (value) => value.showBirds,
      ),
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppTextWidget(
              getTitle(
                context: context,
                isFoster: isFoster,
                showBirds: showBirds,
              ),
              textColor: context.theme.colorScheme.onSurface,
              fontSize: AppDimensions.fontSize26,
              fontWeight: FontWeight.w800,
            ),

            // Actions
            if (showBirds)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Quick find (new)
                  AppPressable(
                    child: GestureDetector(
                      onTap: () {
                        context.showBirdsSpotlight();
                      },
                      child: Semantics(
                        button: true,
                        label: context.localization.spotlightTitle,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.theme.colorScheme.primary.withValues(alpha: 0.1),
                          ),
                          child: Icon(
                            Icons.search_rounded,
                            color: context.theme.colorScheme.primary,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  AppTextWidget(
                    context.localization.pedigreeTree,
                    textColor: context.theme.colorScheme.primary,
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w600,
                    onWidgetTap: () {
                      context.pushNamed(
                        AppRouterEnum.pedigree.name,
                      );
                    },
                    withBackground: true,
                    backgroundColor: context.theme.colorScheme.primary.withValues(alpha: 0.1),
                    backgroundRadius: AppDimensions.radius20,
                    backgroundHorizontalPadding: AppDimensions.marginOrPadding14,
                    backgroundVerticalPadding: AppDimensions.marginOrPadding08,
                    prefix: Icon(
                      Icons.account_tree,
                      color: context.theme.colorScheme.primary,
                      size: AppDimensions.iconSize16,
                    ),
                    prefixSpace: AppDimensions.marginOrPadding08,
                    isExpanded: false,
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }

  String getTitle({
    required BuildContext context,
    required bool isFoster,
    required bool showBirds,
  }) {
    var title = '';

    if (showBirds && isFoster) return title = context.localization.fosterBirds;
    if (showBirds && !isFoster) return title = context.localization.theBirds;
    if (!showBirds) return title = context.localization.birdsManagement;

    return title;
  }
}
