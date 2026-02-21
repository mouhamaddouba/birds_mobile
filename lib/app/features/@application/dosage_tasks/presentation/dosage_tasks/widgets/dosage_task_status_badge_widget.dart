import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class DosageTaskStatusBadgeWidget extends ConsumerWidget {
  final String status;

  const DosageTaskStatusBadgeWidget({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;

    final String label;
    switch (status) {
      case 'pending':
        label = loc.statusPending;
        break;
      case 'completed':
        label = loc.statusCompleted;
        break;
      case 'overdue':
        label = loc.statusOverdue;
        break;
      case 'skipped':
        label = loc.statusSkipped;
        break;
      default:
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding10,
        vertical: AppDimensions.marginOrPadding04,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.radius08),
      ),
      child: AppTextWidget(
        label,
        textColor: Colors.white,
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Color get _backgroundColor {
    switch (status) {
      case 'pending':
        return const Color(0xFFFFC107);
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'overdue':
        return const Color(0xFFF44336);
      case 'skipped':
        return const Color(0xFF9E9E9E);
      default:
        return const Color(0xFF9E9E9E);
    }
  }
}
