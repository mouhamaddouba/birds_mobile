import 'package:bird_matching_app/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class HealthDashboardAppBarView extends ConsumerWidget {
  const HealthDashboardAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppTextWidget(
          context.localization.healthManagement,
          textAlign: TextAlign.start,
          textColor: context.theme.colorScheme.primary,
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w700,
        ),
        AppIconWidget(
          iconData: Icons.refresh,
          onTap: () {
            final controller = ref.refresh(
              healthDashboardControllerProvider.notifier,
            );
            controller.refresh(
              onFailure: (
                message,
                dialogTypeEnum,
              ) async {
                context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                );
              },
            );
          },
        ),
      ],
    );
  }
}
