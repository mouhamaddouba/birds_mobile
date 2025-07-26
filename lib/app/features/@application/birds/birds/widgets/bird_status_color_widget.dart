// import 'package:bird_matching_app/app/core/values/app_colors.dart';
// import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
// import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
// import 'package:bird_matching_app/app/core/values/constants/app_constants.dart';
// import 'package:bird_matching_app/app/features/@application/birds/birds/extensions/bird_status_extensions.dart';
// import 'package:bird_matching_app/app/features/@application/birds/birds/view_models/bird_view_model.dart';
// import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
// import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
// class BirdStatusColorWidget extends HookConsumerWidget {
//   final int index;
//   // final BirdViewModel viewModel;
//
//   const BirdStatusColorWidget({
//     super.key,
//     required this.index,
//     // required this.viewModel,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     // final BirdStatusExtension? status = BirdStatusExtension.fromString(viewModel.bird.status);
//
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// Id with status
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             /// ID
//             AppTextWidget(
//               // bird.ringNumber.toString(),
//               'AB-12345',
//               textColor: AppColors.black07,
//               fontSize: AppDimensions.fontSize18,
//               fontWeight: FontWeight.w700,
//               maxLines: 1,
//             ),
//
//             /// Space
//             Gap(AppDimensions.marginOrPadding08),
//
//             /// Status
//             AppTextWidget(
//               // bird.status.toString(),
//               'صحيح',
//               textColor: AppColors.green07,
//               backgroundColor: AppColors.green07.withValues(alpha: 0.2),
//               // status!.displayText,
//               // textColor: status.textColor,
//               // backgroundColor: status.color,
//               fontSize: AppDimensions.fontSize12,
//               fontWeight: FontWeight.w500,
//               withBackground: true,
//               backgroundRadius: AppDimensions.radius30,
//               height: AppDimensions.height20,
//               isExpanded: false,
//               suffix: AppIconWidget(
//                 iconPath: AppAssets.healthy,
//                 size: 16,
//                 color: AppColors.green07,
//                 // color: status.color,
//               ),
//             ),
//           ],
//         ),
//
//         /// Space
//         Gap(AppDimensions.marginOrPadding20),
//
//         ///
//         Row(
//           children: [
//             /// Color const
//             AppTextWidget(
//               // 'Color:\t${bird.color.toString()}',
//               'اللون:',
//               textColor: AppColors.black03,
//               fontSize: AppDimensions.fontSize14,
//               fontWeight: FontWeight.w400,
//               maxLines: AppConstants.maxLines1,
//             ),
//
//             /// Space
//             Gap(AppDimensions.marginOrPadding04),
//
//             /// Color from api
//             AppTextWidget(
//               // 'Color:\t${bird.color.toString()}',
//               'الأزرق',
//               textColor: AppColors.black03,
//               fontSize: AppDimensions.fontSize14,
//               fontWeight: FontWeight.w700,
//               maxLines: AppConstants.maxLines1,
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }
