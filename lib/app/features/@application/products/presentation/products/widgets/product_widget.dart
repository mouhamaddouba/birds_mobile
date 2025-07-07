import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/products/routing/products_routing.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/products/view_models/product_view_model.dart';
import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_quantity_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../../../../../core/values/app_colors.dart';
import '../../../../../../core/values/constants/app_assets.dart';
import '../../../../../../global_widgets/app_button_widget.dart';
import '../../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../../global_widgets/app_image_widget.dart';
import '../../../../cart/presentation/cart/providers/carts_service_provider.dart';

class ProductWidget extends HookConsumerWidget {
  final int index;
  final ProductViewModel viewModel;
  final bool isInCart;
  final void Function(
    int quantity,
  ) onChange;
  final void Function() onDelete;

  const ProductWidget({
    super.key,
    required this.index,
    required this.viewModel,
    required this.isInCart,
    required this.onChange,
    required this.onDelete,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final product = viewModel.product;

    final isImageNull = product.image == null;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 0,
        maxHeight: double.infinity,
      ),
      child: AppBorderedContainerWidget(
        padding: EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding10,
        ),
        onTap: () {
          context.productsToProductsDetails(
            id: product.id,
            quantity: viewModel.currentQuantity,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            AppImageWidget(
              path: product.image?.toUrl ?? AppAssets.logo,
              // width: AppDimensions.width60,
              height: AppDimensions.height120,
              isRounded: true,
              radius: AppDimensions.radius10,
              backgroundColor: AppColors.gray08,
              fit: isImageNull ? BoxFit.contain : BoxFit.cover,
            ).addMargin(
              bottom: AppDimensions.marginOrPadding08,
            ),

            // Name
            AppTextWidget(
              product.name.toString(),
              textColor: AppColors.black07,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w500,
              maxLines: 1,
            ).addMargin(
              bottom: AppDimensions.marginOrPadding08,
            ),

            // Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Code
                AppTextWidget(
                  'اللون: ${product.color}',
                  textColor: AppColors.black06,
                  fontSize: AppDimensions.fontSize12,
                  fontWeight: FontWeight.w400,
                  // isChip: true,
                  // withBackground: true,
                  backgroundRadius: AppDimensions.radius50,
                  isAutoSized: true,
                  maxLines: 1,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Count
                AppTextWidget(
                  'العدد: ${viewModel.product.count.toString()}',
                  textColor: AppColors.black06,
                  fontSize: AppDimensions.fontSize12,
                  fontWeight: FontWeight.w400,
                  // isChip: true,
                  // withBackground: true,
                  backgroundRadius: AppDimensions.radius08,
                  isAutoSized: true,
                  maxLines: 1,
                ),
              ],
            ).addMargin(
              bottom: AppDimensions.marginOrPadding08,
            ),

            // Quantity
            AppQuantityWidget(
              quantity: viewModel.currentQuantity,
              availableQuantity: int.parse(
                product.count,
              ),
              onChange: (
                int quantity,
              ) {
                onChange(
                  quantity,
                );
              },
              onDelete: !isInCart
                  ? null
                  : () {
                      final cartsService = ref.read(
                        cartsServiceProvider,
                      );
                      cartsService.delete(
                        cartItemId: viewModel.cartItem?.id ?? 0,
                        onSuccess: (
                          String message,
                        ) {
                          onDelete();

                          context.showAlertDialog(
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
            ).addMargin(
              start: AppDimensions.marginOrPadding08,
              end: AppDimensions.marginOrPadding08,
            ),

            // Spacer
            Spacer(),

            // Space
            // Gap(
            //   AppDimensions.marginOrPadding10,
            // ),

            // Add to cart
            AppButtonWidget(
              text: isInCart ? 'تحديث'.hardcoded : 'أضف إلى لعربة'.hardcoded,
              textColor: AppColors.white01,
              width: double.infinity,
              height: AppDimensions.height30,
              color: AppColors.orange01,
              onPressed: () {
                final cartsService = ref.read(
                  cartsServiceProvider,
                );
                cartsService.upsert(
                  cartItemId: viewModel.cartItem?.id,
                  productId: viewModel.product.id,
                  quantity: viewModel.currentQuantity,
                  onSuccess: (
                    String message,
                  ) {
                    context.showAlertDialog(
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
    );
  }
}
