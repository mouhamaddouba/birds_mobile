import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

class ProductDetailsInfoView extends ConsumerWidget {
  final Product product;

  const ProductDetailsInfoView({
    super.key,
    required this.product,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final data = [
      [
        'كود المنتج',
        product.code,
      ],
      [
        'العدد',
        product.count,
      ],
      if (product.colorId != null)
        [
          'اسم المستودع',
          product.colorModel?.name ?? '',
        ],
      if (product.markingId != null)
        [
          'اسم الفرع',
          product.marking?.name ?? '',
        ],
      [
        'النوع',
        product.bird ?? '',
      ],
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.gray05,
        ),
      ),
      child: Column(
        children: List.generate(
          data.length,
          (rowIndex) {
            final label = data[rowIndex][0];
            final value = data[rowIndex][1];

            return Row(
              children: [
                // Label
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(
                      AppDimensions.marginOrPadding08,
                    ),
                    decoration: BoxDecoration(
                      border: BorderDirectional(
                        end: BorderSide(
                          color: AppColors.gray05,
                        ),
                        bottom: rowIndex != data.length - 1
                            ? BorderSide(
                                color: AppColors.gray05,
                              )
                            : BorderSide.none,
                      ),
                    ),
                    child: AppTextWidget(
                      label.toString(),
                      maxLines: 1,
                    ),
                  ),
                ),

                // Value
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(
                      AppDimensions.marginOrPadding08,
                    ),
                    decoration: BoxDecoration(
                      border: BorderDirectional(
                        bottom: rowIndex != data.length - 1
                            ? BorderSide(
                                color: AppColors.gray05,
                              )
                            : BorderSide.none,
                      ),
                    ),
                    child: AppTextWidget(
                      value.toString(),
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
