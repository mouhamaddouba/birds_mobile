import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/features/@application/birds/foster_schedule/presentation/foster_schedule_content.dart';

class FosterSchedulePage extends ConsumerWidget {
  const FosterSchedulePage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppBasePage(
      appBar: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back,
            ),
          ),
          Expanded(
            child: AppTextWidget(
              context.localization.fosterBirdsEggSchedule,
              fontSize: AppDimensions.fontSize18,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(
            width: 48,
          ),
        ],
      ),
      content: const FosterScheduleContent(),
    );
  }
}
