import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_motion.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdsToggleView extends ConsumerWidget {
  const BirdsToggleView({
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

    final scheme = context.theme.colorScheme;

    // Segmented control: a sliding iridescent pill under two labels.
    return Container(
      height: 52,
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding04,
      ),
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: AppMotion.medium,
            curve: AppMotion.settle,
            alignment: isFoster ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: AppIridescentSurface(
                borderRadius: BorderRadius.circular(22),
              ),
            ),
          ),
          Row(
            children: [
              // Bird Profiles Button
              Expanded(
                child: _ToggleButtonWidget(
                  icon: Icons.pets,
                  label: context.localization.theBirds,
                  isSelected: !isFoster,
                  onTap: () {
                    final controller = ref.read(
                      birdsControllerProvider.notifier,
                    );
                    controller.showBirds(
                      onFailure: (
                        message,
                        dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                        );
                      },
                    );
                  },
                ),
              ),

              // Foster Birds Button
              Expanded(
                child: _ToggleButtonWidget(
                  icon: Icons.home,
                  label: context.localization.fosterBirds,
                  isSelected: isFoster,
                  onTap: () {
                    final controller = ref.read(
                      birdsControllerProvider.notifier,
                    );
                    controller.showFoster(
                      onFailure: (
                        message,
                        dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Individual toggle button
class _ToggleButtonWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleButtonWidget({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = context.theme.colorScheme;
    final color = isSelected ? AppColors.white01 : scheme.onSurface.withValues(alpha: 0.6);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (!isSelected) {
          HapticFeedback.selectionClick();
        }
        onTap();
      },
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: AppMotion.medium,
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: child,
              ),
              child: Icon(
                icon,
                key: ValueKey(isSelected),
                color: color,
                size: AppDimensions.iconSize20,
              ),
            ),
            const Gap(
              AppDimensions.marginOrPadding08,
            ),
            Flexible(
              child: AnimatedDefaultTextStyle(
                duration: AppMotion.medium,
                style: TextStyle(
                  fontFamily: AppFonts.family,
                  color: color,
                  fontSize: AppDimensions.fontSize14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
