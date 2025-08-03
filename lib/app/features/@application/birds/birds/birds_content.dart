import 'package:bird_matching_app/app/features/@application/birds/birds/widgets/views/birds_list_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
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
    return BirdsListView();
  }
}

// return Padding(
//       padding: const EdgeInsetsDirectional.only(
//         bottom: AppDimensions.marginOrPadding10,
//         start: AppDimensions.marginOrPadding10,
//         end: AppDimensions.marginOrPadding10,
//       ),
//       child: Column(
//         children: [
//           AppListTileWidget(
//             title: 'text',
//           ),
//
//           // Space
//           Gap(
//             AppDimensions.marginOrPadding10,
//           ),
//
//           AppListTileWidget(
//             title: 'text',
//           ),
//         ],
//       ),
//     );
