import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/utils/app_function_utils.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/global_pages/app_base_page.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../global_widgets/app_image_widget.dart';
import 'login_content.dart';
import 'providers/login_controller_provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({
    super.key,
  });

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.afterViewReady(
      callback: () {
        final controller = ref.read(
          loginControllerProvider.notifier,
        );

        controller.afterViewReady(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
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
      // backgroundImagePath: AppAssets.worker,
      backgroundWidget: Stack(
        children: [
          // Background
          Positioned.fill(
            child: AppImageWidget(
              path: AppAssets.birdsBackground,
              fit: BoxFit.cover,
            ),
          ),

          // Background bottom overlay
          PositionedDirectional(
            start: AppDimensions.zero,
            end: AppDimensions.zero,
            bottom: AppDimensions.zero,
            child: Container(
              height: context.height * 0.5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black,
                    Colors.black54,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Logo
        ],
      ),
      content: LoginContent(),
      withHorizontalPadding: false,
      overlapSystemBars: true,
      systemNavigationBarColor: Colors.black,
    );
  }
}
