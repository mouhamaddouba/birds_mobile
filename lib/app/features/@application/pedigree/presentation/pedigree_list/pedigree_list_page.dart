import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/providers/pedigree_list_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/widgets/views/pedigree_list_content.dart';

import 'package:birds_mobile/app/global_widgets/app_back_widget.dart';
import 'package:gap/gap.dart';

class PedigreeListPage extends ConsumerStatefulWidget {
  const PedigreeListPage({super.key});

  @override
  ConsumerState<PedigreeListPage> createState() => _PedigreeListPageState();
}

class _PedigreeListPageState extends ConsumerState<PedigreeListPage> {
  @override
  void initState() {
    super.initState();
    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(pedigreeListControllerProvider.notifier);
        controller.refresh(
          onFailure: (message, dialogTypeEnum) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBasePage(
      withHorizontalPadding: false,
      appBar: Row(
        children: [
          const AppBackWidget(),
          const Gap(AppDimensions.marginOrPadding12),
          AppTextWidget(
            context.localization.pedigreeTree,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w700,
            textColor: context.theme.colorScheme.primary,
          ),
        ],
      ),
      content: const PedigreeListContent(),
    );
  }
}
