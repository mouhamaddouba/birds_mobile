import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Improved toggle widget for switching between Bird Profiles and Foster Birds
class BirdsToggleWidget extends ConsumerWidget {
  const BirdsToggleWidget({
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

    return AppContainerWidget(
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding04,
      ),
      borderRadius: AppDimensions.radius12,
      shadowBottom: true,
      shadowEnd: true,
      shadowColor: context.theme.primaryColor.applyOpacity(
        value: 0.15,
      ),
      shadowBlurRadius: 6,
      shadowSpreadRadius: 0,
      child: Row(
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

          const Gap(
            AppDimensions.marginOrPadding08,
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
        AppDimensions.radius10,
      ),
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 250,
        ),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.marginOrPadding14,
          horizontal: AppDimensions.marginOrPadding16,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    context.theme.primaryColor,
                    context.theme.primaryColor.applyOpacity(
                      value: 0.8,
                    ),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius10,
          ),
          border: Border.all(
            color: isSelected
                ? context.theme.primaryColor
                : context.theme.dividerColor.applyOpacity(
                    value: 0.3,
                  ),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: context.theme.primaryColor.applyOpacity(
                      value: 0.3,
                    ),
                    blurRadius: 8,
                    offset: const Offset(
                      0,
                      2,
                    ),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppColors.white01
                  : context.theme.colorScheme.onSurface.applyOpacity(
                      value: 0.6,
                    ),
              size: AppDimensions.iconSize22,
            ),
            const Gap(
              AppDimensions.marginOrPadding08,
            ),
            Flexible(
              child: AppTextWidget(
                label,
                textColor: isSelected ? AppColors.white01 : context.theme.colorScheme.onSurface,
                fontSize: AppDimensions.fontSize14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                maxLines: 1,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
