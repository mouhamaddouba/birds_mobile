import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
import 'package:bird_matching_app/app/features/models/product_collection.dart';
import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class CollectionDropDownWidget extends HookConsumerWidget {
  final ProductCollection? collection;
  final void Function(
    ProductCollection? collection,
  ) onChange;

  const CollectionDropDownWidget({
    super.key,
    required this.collection,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemState = useState<ProductCollection?>(
      collection,
    );

    useEffect(
      () {
        if (collection?.id != itemState.value?.id) {
          itemState.value = collection;
        }

        return null;
      },
      [
        collection,
      ],
    );

    final items = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.collections,
      ),
    );

    return AppLabelValueWidget(
      label: ''.hardcoded,
      valueWidget: AppDropDownWidget<ProductCollection>(
        value: collection,
        items: items,
        builder: (
          BuildContext context,
          int index,
        ) {
          return AppTextWidget(
            items[index].nameFirst,
            withBackground: true,
            backgroundVerticalPadding: AppDimensions.marginOrPadding10,
          );
        },
        selectedItem: AppTextWidget(
          itemState.value?.nameFirst ?? '',
          withBackground: true,
          suffix: AppIconWidget(
            iconData: Icons.arrow_drop_down_rounded,
          ),
        ),
        onChanged: (
          ProductCollection? value,
        ) {
          itemState.value = value;

          onChange.call(
            value,
          );
        },
      ),
    );
  }
}
