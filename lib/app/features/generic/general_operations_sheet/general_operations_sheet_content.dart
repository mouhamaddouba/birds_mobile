import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/generic/general_operations_sheet/widgets/general_operations_sheet_operation_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/general_operations_sheet_controller_provider.dart';

class GeneralOperationSheetContent extends ConsumerWidget {
  final void Function()? onDelete;
  final void Function()? onEdit;

  const GeneralOperationSheetContent({
    super.key,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final withDelete = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withDelete,
      ),
    );

    final withEdit = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withEdit,
      ),
    );

    return ListView(
      shrinkWrap: true,
      children: [
        // Delete
        if (withDelete)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.delete,
            iconData: Icons.delete_outline_rounded,
            onTap: onDelete,
            color: AppColors.red01,
          ),

        // Edit
        if (withEdit)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.edit,
            iconData: Icons.edit_outlined,
            onTap: onEdit,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
