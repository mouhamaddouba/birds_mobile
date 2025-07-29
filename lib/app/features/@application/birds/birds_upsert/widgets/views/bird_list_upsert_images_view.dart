// import 'dart:io';
//
// import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
// import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/bird_image_widget.dart';
// import 'package:bird_matching_app/app/global_widgets/app_label_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
// import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
// import 'package:bird_matching_app/app/core/values/app_colors.dart';
// import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
// import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
// import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
//
// import '../../providers/bird_upsert_controller_provider.dart';
//
// class BirdListUpsertImagesView extends HookConsumerWidget {
//   const BirdListUpsertImagesView({
//     super.key,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final isLoading = ref.watch(
//       birdUpsertControllerProvider.select(
//         (value) => value.isLoading,
//       ),
//     );
//
//     if (isLoading) {
//       return const SizedBox.shrink();
//     }
//
//     final bird = ref.watch(
//       birdUpsertControllerProvider.select(
//         (value) => value.bird,
//       ),
//     );
//
//     final isEditingMode = ref.watch(
//       birdUpsertControllerProvider.select(
//         (value) => value.isEditingMode,
//       ),
//     );
//
//     // final imagesToUpload = ref.watch(
//     //   birdUpsertControllerProvider.select(
//     //     (value) => value.imagesToUpload,
//     //   ),
//     // );
//
//     // final images = [
//     //   ...bird.primaryImage.map(
//     //     (element) => element.image,
//     //   ),
//     //   ...imagesToUpload.map(
//     //     (element) => element.path,
//     //   ),
//     // ];
//
//
//     // final images = [
//
//
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppLabelWidget(
//           label: context.localization.image,
//           textColor: context.theme.textTheme.labelMedium!.color,
//           fontSize: context.theme.textTheme.labelLarge!.fontSize,
//           fontWeight: FontWeight.w700,
//           isRequired: true,
//         ),
//
//         // Space
//         Gap(
//           AppDimensions.marginOrPadding08,
//         ),
//
//         // Images
//         SizedBox(
//           height: AppDimensions.width80,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             shrinkWrap: true,
//             itemCount: bird.images?.length+1 ?? 1,
//             itemBuilder: (
//               BuildContext context,
//               int index,
//             ) {
//               if (index == 0 && isEditingMode) {
//                 return BirdImageWidget(
//                   image: AppAssets.galleryAdd,
//                   onTap: () async {
//                     final picker = ImagePicker();
//                     final file = await picker.pickImage(
//                       source: ImageSource.gallery,
//                     );
//
//                     if (file != null) {
//                       final controller = ref.read(
//                         birdUpsertControllerProvider.notifier,
//                       );
//                       controller.updateImages(
//                         value: File(
//                           file.path,
//                         ),
//                       );
//                     }
//                   },
//                   backgroundColor: AppColors.white01,
//                 );
//               }
//
//               final path = bird.images?[index].imagePath.toUrl;
//
//               return BirdImageWidget(
//                 image: path,
//                 onClearTap: null,
//                 backgroundColor: AppColors.white01,
//               );
//             },
//             separatorBuilder: (
//               BuildContext context,
//               int index,
//             ) {
//               return Gap(
//                 AppDimensions.marginOrPadding10,
//               );
//             },
//           ),
//         ),
//
//         // Space
//         Gap(
//           AppDimensions.marginOrPadding16,
//         ),
//
//         AppTextWidget(
//           'قم برفع من 1 إلى 10 صور، والصورة الأولى ستكون الأساسية',
//           fontSize: 13,
//         ),
//       ],
//     );
//   }
// }
