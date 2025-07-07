import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/auth/core/values/enums/auth_roles_enum.dart';
import 'package:bird_matching_app/app/features/@application/auth/domain/entities/auth_user_data.dart';

import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_assets.dart';
import '../features/@application/auth/providers/auth_service_provider.dart';
import 'app_image_widget.dart';
import 'app_text_widget.dart';

final userProvider = FutureProvider.autoDispose<AuthUserData?>(
  (ref) async {
    final authService = ref.read(
      authServiceProvider,
    );

    return await authService.user;
  },
);

class AppProfileInfoWidget extends ConsumerWidget {
  const AppProfileInfoWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userAsyncValue = ref.watch(
      userProvider,
    );

    return userAsyncValue.when(
      data: (
        AuthUserData? user,
      ) =>
          Row(
        children: [
          // Profile
          AppImageWidget(
            path: AppAssets.profileTest,
            width: AppDimensions.width60,
            height: AppDimensions.height60,
            isCircle: true,
            radius: AppDimensions.height60,
            border: Border.all(
              color: context.theme.colorScheme.primary,
              width: AppDimensions.thickness03,
            ),
            borderPadding: const EdgeInsetsDirectional.all(
              AppDimensions.marginOrPadding02,
            ),
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name
              AppTextWidget(
                user?.name ?? '',
                textColor: context.theme.colorScheme.onPrimary,
                fontSize: AppDimensions.fontSize18,
                fontWeight: FontWeight.w700,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding04,
              ),

              // Role
              AppTextWidget(
                user?.role == AuthRolesEnum.employee.key ? 'موظف المستودع'.hardcoded : 'مسؤول الفرع'.hardcoded,
                textColor: context.theme.colorScheme.onPrimary,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w500,
              ),
            ],
          )
        ],
      ),
      error: (error, stackTrace) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }
}
