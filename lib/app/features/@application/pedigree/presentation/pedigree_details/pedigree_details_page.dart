import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_back_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_details/providers/pedigree_details_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_details/widgets/pedigree_details_content.dart';

class PedigreeDetailsPage extends ConsumerStatefulWidget {
  final int birdId;

  const PedigreeDetailsPage({
    super.key,
    required this.birdId,
  });

  @override
  ConsumerState<PedigreeDetailsPage> createState() => _PedigreeDetailsPageState();
}

class _PedigreeDetailsPageState extends ConsumerState<PedigreeDetailsPage> {
  @override
  void initState() {
    super.initState();
    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(pedigreeDetailsControllerProvider(widget.birdId).notifier);
        controller.afterViewReady(
          onFailure: (message, dialogTypeEnum) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () => context.pop(),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(pedigreeDetailsControllerProvider(widget.birdId).select((s) => s.isLoading));

    return AppBasePage(
      appBar: Row(
        children: [
          const AppBackWidget(),
          const Gap(AppDimensions.marginOrPadding10),
          AppTextWidget(
            context.localization.pedigreeTree, // To be added to l10n
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w600,
          ),
          if (isLoading) ...[
            const Gap(AppDimensions.marginOrPadding12),
            ClipRect(
              child: SizedBox(
                width: AppDimensions.iconSize16,
                height: AppDimensions.iconSize16,
                child: AppProgressWidget(
                  size: AppDimensions.iconSize16,
                  lineWidth: 2,
                  color: context.theme.primaryColor,
                ),
              ),
            ),
          ],
        ],
      ),
      content: PedigreeDetailsContent(birdId: widget.birdId),
      withHorizontalPadding: false,
    );
  }
}
