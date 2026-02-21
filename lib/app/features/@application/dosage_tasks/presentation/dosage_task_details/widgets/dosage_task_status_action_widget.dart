import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class DosageTaskStatusActionWidget extends ConsumerWidget {
  final String currentStatus;
  final bool isLoading;
  final VoidCallback onMarkCompleted;
  final VoidCallback onMarkSkipped;
  final VoidCallback onMarkPending;

  const DosageTaskStatusActionWidget({
    super.key,
    required this.currentStatus,
    required this.isLoading,
    required this.onMarkCompleted,
    required this.onMarkSkipped,
    required this.onMarkPending,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                const AppIconWidget(
                  iconData: Icons.settings,
                  size: AppDimensions.iconSize20,
                ),
                const Gap(AppDimensions.marginOrPadding08),
                AppTextWidget(
                  loc.changeStatus,
                  fontSize: AppDimensions.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
                if (isLoading) ...[
                  const Gap(AppDimensions.marginOrPadding12),
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: AppProgressWidget(),
                  ),
                ],
              ],
            ),

            const Gap(AppDimensions.marginOrPadding12),

            /// Action buttons
            Wrap(
              spacing: AppDimensions.marginOrPadding08,
              runSpacing: AppDimensions.marginOrPadding08,
              children: [
                if (currentStatus != 'completed')
                  AppButtonWidget(
                    text: loc.markCompleted,
                    icon: AppIconWidget(
                      iconData: Icons.check_circle_outline,
                      color: isLoading ? null : const Color(0xFF4CAF50),
                    ),
                    isBordered: true,
                    isGradient: false,
                    borderColor: const Color(0xFF4CAF50),
                    textColor: const Color(0xFF4CAF50),
                    radius: AppDimensions.radius08,
                    onPressed: isLoading ? null : onMarkCompleted,
                  ),
                if (currentStatus != 'skipped')
                  AppButtonWidget(
                    text: loc.markSkipped,
                    icon: AppIconWidget(
                      iconData: Icons.cancel_outlined,
                      color: isLoading ? null : const Color(0xFF9E9E9E),
                    ),
                    isBordered: true,
                    isGradient: false,
                    borderColor: const Color(0xFF9E9E9E),
                    textColor: const Color(0xFF9E9E9E),
                    radius: AppDimensions.radius08,
                    onPressed: isLoading ? null : onMarkSkipped,
                  ),
                if (currentStatus != 'pending' && currentStatus != 'overdue')
                  AppButtonWidget(
                    text: loc.markPending,
                    icon: AppIconWidget(
                      iconData: Icons.pending_actions,
                      color: isLoading ? null : const Color(0xFFFFC107),
                    ),
                    isBordered: true,
                    isGradient: false,
                    borderColor: const Color(0xFFFFC107),
                    textColor: const Color(0xFFFFC107),
                    radius: AppDimensions.radius08,
                    onPressed: isLoading ? null : onMarkPending,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
