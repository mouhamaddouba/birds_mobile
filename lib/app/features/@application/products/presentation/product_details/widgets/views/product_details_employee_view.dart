import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/widgets/user_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsEmployeeView extends ConsumerWidget {
  const ProductDetailsEmployeeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final order = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.order,
      ),
    );

    if (order == null) {
      return const SizedBox.shrink();
    }

    final isEmployee = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    if (!isEmployee && order.employee == null) {
      return const SizedBox.shrink();
    }

    if (isEmployee && order.user == null) {
      return const SizedBox.shrink();
    }

    final title = isEmployee ? 'صاحب الطلب'.hardcoded : 'الموظف'.hardcoded;
    final name = isEmployee ? order.user!.name : order.employee!.name;
    final marking = isEmployee ? order.user!.marking?.name : order.employee!.marking?.name;
    final image = isEmployee ? order.user!.image?.toUrl : order.employee!.image?.toUrl;

    return AppLabelValueWidget(
      label: title,
      valueWidget: UserWidget(
        name: name,
        address: marking?['ar'] ?? '',
        image: image,
      ),
    ).addMargin(
      start: AppDimensions.pageHorizontalPadding,
      top: AppDimensions.marginOrPadding30,
      end: AppDimensions.pageHorizontalPadding,
    );
  }
}
