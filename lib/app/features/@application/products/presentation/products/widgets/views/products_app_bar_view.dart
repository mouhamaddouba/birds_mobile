import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/products/hooks/products_search_hook.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_profile_app_bar_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../providers/products_controller_provider.dart';

class ProductsAppBarView extends HookConsumerWidget {
  const ProductsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final search = ref.watch(
      productsControllerProvider.select(
        (value) => value.search,
      ),
    );

    final searchTextEditingController = useProductsSearch(
      ref: ref,
      initialText: search,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile
        AppProfileAppBarWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding40,
        ),

        // Search
        AppLabelValueWidget(
          // label: ''.hardcoded,
          // isRequired: true,
          valueWidget: AppTextFieldWidget(
            text: search,
            textController: searchTextEditingController,
            fontSize: AppDimensions.fontSize16,
            hintText: 'البحث'.hardcoded,
            textInputAction: TextInputAction.done,
            backgroundColor: AppColors.white01,
            suffixIcon: AppIconWidget(
              iconData: Icons.search,
              color: AppColors.gray11,
            ),
            onFieldSubmitted: (
              String text,
            ) {
              final controller = ref.read(
                productsControllerProvider.notifier,
              );
              controller.getAll(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                  );
                },
              );
            },
            suffixIconData: search.isEmpty == true ? null : Icons.clear,
            onSuffixIconTap: () {
              searchTextEditingController.clear();

              final controller = ref.read(
                productsControllerProvider.notifier,
              );
              controller.getAll(
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
                    message: message,
                  );
                },
              );
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding20,
        ),
      ],
    );
  }
}
