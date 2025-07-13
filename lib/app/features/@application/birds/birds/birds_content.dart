import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BirdsContent extends ConsumerWidget {
  const BirdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    /// List birds
    return ListView.separated(
      padding: EdgeInsets.only(
        top: AppDimensions.marginOrPadding20,
        bottom: AppDimensions.marginOrPadding300,
      ),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: BouncingScrollPhysics(),
      // itemCount: birds.length,
      itemCount: 10,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        // return OrderWidget(
        //   order: orders[index],
        // );

        return Card(
          color: AppColors.required,
          child: Container(
            height: 150,
          ),
        );
      },
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return Gap(
          AppDimensions.marginOrPadding30,
        );
      },
    );
  }
}
