import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';

import '../../../../../global_widgets/app_default_dialog_widget.dart';
import 'hooks/account_update_name_hook.dart';
import 'providers/account_update_controller_provider.dart';

class AccountUpdateContent extends HookConsumerWidget {
  const AccountUpdateContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userData = ref.watch(
      accountUpdateControllerProvider.select(
        (value) => value.userData,
      ),
    );

    final nameTextEditingController = useAccountUpdateName(
      ref: ref,
      initialText: userData?.name ?? '',
    );

    useEffect(
      () {
        if (userData?.name != nameTextEditingController.text) {
          nameTextEditingController.text = userData?.name ?? '';
        }
        return null;
      },
      [
        userData?.name,
      ],
    );

    return Column(
      children: [
        // Space
        Gap(
          AppDimensions.height16,
        ),

        // Content
        Container(
          decoration: BoxDecoration(
            color: AppColors.white01,
            borderRadius: BorderRadius.circular(
              AppDimensions.radius10,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.gray03,
                blurRadius: AppDimensions.radius08,
                offset: Offset.zero,
              ),
            ],
          ),
          child: Ink(
            width: double.infinity,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
              vertical: AppDimensions.marginOrPadding24,
            ),
            decoration: BoxDecoration(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(
                AppDimensions.radius16,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Image
                // Consumer(
                //   builder: (
                //     BuildContext context,
                //     WidgetRef ref,
                //     Widget? child,
                //   ) {
                //     final imageToUpload = ref.watch(
                //       accountUpdateControllerProvider.select(
                //         (value) => value.imageToUpload,
                //       ),
                //     );

                //     final image = imageToUpload?.path ?? AppAssets.profileTest;

                //     return Stack(
                //       children: [
                //         // Image
                //         AppImageWidget(
                //           path: image,
                //           width: AppDimensions.width100,
                //           height: AppDimensions.height100,
                //           radius: AppDimensions.radius16,
                //           isRounded: true,
                //           fit: BoxFit.cover,
                //         ),

                //         // Clear
                //         if (imageToUpload != null)
                //           PositionedDirectional(
                //             end: AppDimensions.marginOrPadding06,
                //             top: AppDimensions.marginOrPadding06,
                //             child: AppIconWidget(
                //               iconData: Icons.clear_rounded,
                //               size: AppDimensions.iconSize16,
                //               color: AppColors.red05,
                //               onTap: () {
                //                 final controller = ref.read(
                //                   accountUpdateControllerProvider.notifier,
                //                 );
                //                 controller.updateImage(
                //                   value: null,
                //                 );
                //               },
                //             ),
                //           ),
                //       ],
                //     );
                //   },
                // ),

                // Space
                // const Gap(
                //   AppDimensions.marginOrPadding12,
                // ),

                // Change image
                // AppButtonWidget(
                //   text: context.localization.changePhoto,
                //   textColor: AppColors.black06,
                //   width: AppDimensions.width100,
                //   height: AppDimensions.height36,
                //   color: AppColors.gray10,
                //   onPressed: () async {
                //     final picker = ImagePicker();
                //     final file = await picker.pickImage(
                //       source: ImageSource.gallery,
                //     );

                //     if (file != null) {
                //       final controller = ref.read(
                //         accountUpdateControllerProvider.notifier,
                //       );
                //       controller.updateImage(
                //         value: File(
                //           file.path,
                //         ),
                //       );
                //     }
                //   },
                //   isGradient: false,
                // ),

                // Space
                // const Gap(
                //   AppDimensions.marginOrPadding24,
                // ),

                // Nickname
                AppLabelValueWidget(
                  label: context.localization.fullName,
                  valueWidget: AppTextFieldWidget(
                    textController: nameTextEditingController,
                    textAlign: TextAlign.start,
                    hintText: context.localization.fullName,
                  ),
                  isRequired: true,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Email
                AppLabelValueWidget(
                  label: context.localization.email,
                  valueWidget: AppTextFieldWidget(
                    text: userData?.email ?? '',
                    isEnabled: false,
                    textAlign: TextAlign.start,
                    hintText: context.localization.email,
                  ),
                  isRequired: true,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding32,
                ),

                // Submit
                AppButtonWidget(
                  text: context.localization.save,
                  width: AppDimensions.width80,
                  height: AppDimensions.height40,
                  color: AppColors.black05,
                  onPressed: () {
                    final controller = ref.read(
                      accountUpdateControllerProvider.notifier,
                    );
                    controller.update(
                      onSuccess: (
                        String message,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: DialogTypeEnum.success,
                        );
                      },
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
                  isGradient: false,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
