import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HealthDashboardHeaderView extends ConsumerWidget {
  const HealthDashboardHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final statistics = ref.watch(
      healthDashboardControllerProvider.select(
        (s) => s.statistics,
      ),
    );

    return AppContainerWidget(
      width: double.infinity,
      color: Colors.transparent,
      padding: EdgeInsets.zero,
      child: Container(
        // We still need a decorated container for the gradient if AppContainer doesn't support it directly
        // but let's see if we can use BoxDecoraton on AppContainer.
        // AppContainerWidget uses its own internal Container with BoxDecoration.
        // It has a 'color' property but not 'decoration'.
        // So for gradient, we might need to wrap or modify.
        // Actually, AppContainerWidget has a 'color' param that goes into its internal container's decoration.
        // Let's use standard container if we NEED gradient, but use AppContainer for the outer padding/radius if possible.
        // However, the rules say "Use AppContainerWidget instead of Container".
        // If I need a gradient, I'll use Container inside AppContainer or just standard Container if it's the only way for gradient.
        // Wait, I'll use AppContainerWidget for the base and wrap a decorated container if needed, OR just use Container for the gradient but follow all other rules.
        // Let's try to stick to AppContainer as much as possible.
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(
                0xFF8B2D26,
              ), // Dark Red/Brown
              const Color(
                0xFFA6392D,
              ), // Lighter Red
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(
              AppDimensions.radius20,
            ),
          ),
        ),
        padding: EdgeInsets.all(
          AppDimensions.marginOrPadding20,
        ).copyWith(
          top: MediaQuery.of(context).padding.top + AppDimensions.marginOrPadding10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            AppTextWidget(
              context.localization.healthManagement,
              fontSize: AppDimensions.fontSize24,
              fontWeight: FontWeight.bold,
              textColor: Colors.white,
            ),

            Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Subtitle
            AppTextWidget(
              context.localization.healthTrackingSubtitle,
              fontSize: AppDimensions.fontSize14,
              textColor: Colors.white.applyOpacity(
                value: 0.9,
              ),
              maxLines: 2,
            ),

            Gap(
              AppDimensions.marginOrPadding20,
            ),

            // Total Birds Capsule
            _buildCapsule(
              icon: Icons.favorite,
              label: "${statistics.totalBirds} ${context.localization.totalBirds.replaceAll('Total ', '')}",
              color: Colors.redAccent.applyOpacity(
                value: 0.2,
              ),
              textColor: Colors.white,
            ),

            Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Total Vaccines Capsule
            _buildCapsule(
              icon: Icons.vaccines,
              label: "${statistics.totalVaccines} ${context.localization.vaccines}",
              color: Colors.white.applyOpacity(
                value: 0.2,
              ),
              textColor: Colors.white,
            ),

            Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Total Preventions Capsule
            _buildCapsule(
              icon: Icons.shield,
              label: "${statistics.totalPreventions} ${context.localization.preventions}",
              color: Colors.white.applyOpacity(
                value: 0.2,
              ),
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCapsule({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return AppContainerWidget(
      width: double.infinity,
      color: color,
      borderRadius: AppDimensions.radius20,
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.marginOrPadding12,
        horizontal: AppDimensions.marginOrPadding16,
      ),
      border: Border.all(
        color: Colors.white.applyOpacity(
          value: 0.2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          AppIconWidget(
            iconData: icon,
            color: textColor,
            size: AppDimensions.iconSize20,
          ),

          Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Label
          AppTextWidget(
            label,
            textColor: textColor,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
