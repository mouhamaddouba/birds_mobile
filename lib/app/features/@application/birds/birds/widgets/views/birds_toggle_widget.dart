import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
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
    return AppContainerWidget(
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding04,
      ),
      child: Row(
        children: [
          // Bird Profiles Button
          Expanded(
            child: _ToggleButton(
              icon: Icons.pets,
              label: context.localization.theBirds,
              isSelected: false,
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
            child: _ToggleButton(
              icon: Icons.home,
              label: context.localization.fosterBirds,
              isSelected: false,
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
class _ToggleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleButton({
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
        AppDimensions.radius08,
      ),
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 200,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.marginOrPadding12,
          horizontal: AppDimensions.marginOrPadding16,
        ),
        decoration: BoxDecoration(
          color: isSelected ? context.theme.primaryColor : context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
          border: Border.all(
            color: isSelected ? context.theme.primaryColor : context.theme.dividerColor,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.white01 : context.theme.colorScheme.onSurface,
              size: AppDimensions.iconSize20,
            ),
            const Gap(
              AppDimensions.marginOrPadding08,
            ),
            Flexible(
              child: AppTextWidget(
                label,
                textColor: isSelected ? AppColors.white01 : context.theme.colorScheme.onSurface,
                fontSize: AppDimensions.fontSize14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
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
