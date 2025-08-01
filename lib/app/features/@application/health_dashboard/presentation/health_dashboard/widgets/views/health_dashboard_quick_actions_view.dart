import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class HealthDashboardQuickActionsView extends ConsumerWidget {
  const HealthDashboardQuickActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding10,
      ),
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: AppDimensions.marginOrPadding10,
        children: [
          QuickAction(
            text: context.localization.addDiseaseRecord,
            icon: Icons.medical_services,
            color: Colors.amber,
            onPressed: () {},
          ),
          QuickAction(
            text: context.localization.addVaccinationRecord,
            icon: Icons.shield,
            color: Colors.cyan,
            onPressed: () {},
          ),
          QuickAction(
            text: context.localization.addPreventionRecord,
            icon: Icons.vaccines,
            color: Colors.green,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final void Function() onPressed;

  const QuickAction({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppDimensions.radius08,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIconWidget(
              iconData: icon,
              color: Colors.white,
            ),

            // Space
            Gap(
              AppDimensions.marginOrPadding08,
            ),

            //
            AppTextWidget(
              text,
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
