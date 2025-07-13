// import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
// import 'package:bird_matching_app/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
// import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';
// import 'package:bird_matching_app/app/global_widgets/app_bordered_container_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
// class BirdWidget extends ConsumerWidget {
//   // final Bird bird;
//
//   const BirdWidget({
//     super.key,
//     // required this.bird,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     return AppBorderedContainerWidget(
//       child: Column(
//         children: [
//           // Status
//           OrderStatusWidget(
//             order: order,
//           ).addPadding(
//             start: AppDimensions.marginOrPadding10,
//             end: AppDimensions.marginOrPadding10,
//             bottom: AppDimensions.marginOrPadding16,
//           ),
//
//           // StatusTimeline
//
//           OrderStatusTimelineWidget(
//             statusTitle: order.statusTitle,
//             statuses: order.statuses,
//           ).addPadding(
//             start: AppDimensions.marginOrPadding10,
//             end: AppDimensions.marginOrPadding10,
//             bottom: AppDimensions.marginOrPadding10,
//           ),
//         ],
//       ),
//     );
//   }
// }
