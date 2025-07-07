import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/orders/enums/order_status_enum.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../models/transfer_order..dart';
import '../providers/transfer_orders_controller_provider.dart';

class TransferOrderStatusWidget extends HookConsumerWidget {
  final TransferOrder transferOrder;

  const TransferOrderStatusWidget({
    super.key,
    required this.transferOrder,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final statusState = useState<String>(
      transferOrder.statusTitle,
    );

    useEffect(
      () {
        if (transferOrder.statusTitle != statusState.value) {
          statusState.value = transferOrder.statusTitle;
        }

        return null;
      },
      [
        transferOrder.statusTitle,
      ],
    );

    final items = OrderStatusEnum.values;

    return AppLabelValueWidget(
      label: ''.hardcoded,
      valueWidget: AppDropDownWidget<OrderStatusEnum>(
        value: OrderStatusEnum.fromCode(
          statusState.value,
        ),
        items: items,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            items[index].arabicText,
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          OrderStatusEnum.fromCode(
            statusState.value,
          ).arabicText,
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
          ),
        ),
        onChanged: (
          OrderStatusEnum? value,
        ) {
          final controller = ref.read(
            transferOrdersControllerProvider.notifier,
          );
          controller.changeStatus(
            id: transferOrder.id,
            status: value?.code ?? '',
            onSuccess: (
              String statusCode,
              String message,
            ) async {
              await context.showAlertDialog(
                message: message,
                dialogTypeEnum: DialogTypeEnum.success,
                onOk: () {
                  context.pop();

                  statusState.value = statusCode;
                },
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
      ),
    );
  }
}
