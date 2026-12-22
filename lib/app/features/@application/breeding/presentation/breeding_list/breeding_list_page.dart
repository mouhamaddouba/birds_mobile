import 'package:flutter/material.dart';
import 'package:birds_mobile/app/global_widgets/app_fab_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/utils/app_function_utils.dart';
import 'package:birds_mobile/app/global_pages/app_base_page.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'breeding_list_content.dart';
import 'routing/breeding_routing.dart';
import 'providers/breeding_list_controller_provider.dart';

class BreedingListPage extends ConsumerStatefulWidget {
  const BreedingListPage({
    super.key,
  });

  @override
  ConsumerState<BreedingListPage> createState() => _BreedingListPageState();
}

class _BreedingListPageState extends ConsumerState<BreedingListPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          breedingListControllerProvider.notifier,
        );
        controller.afterViewReady(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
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
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      withHorizontalPadding: false,
      content: const BreedingListContent(),
      floatingActionButton: AppFabWidget(
        backgroundColor: context.theme.primaryColor,
        child: const AppIconWidget(
          iconData: Icons.add,
          color: Colors.white,
        ),
        onPressed: () {
          context.breedingToUpsertBreeding();
        },
      ),
    );
  }
}
