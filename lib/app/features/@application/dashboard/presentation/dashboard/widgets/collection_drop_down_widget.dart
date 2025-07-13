// import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
// import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
// import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/providers/dashboard_controller_provider.dart';
// import 'package:bird_matching_app/app/global_widgets/app_drop_down_widget.dart';
// import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
// import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
// import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';
//
// class ParentDropDownWidget extends HookConsumerWidget {
//   final Bird? bird;
//   final void Function(
//     Bird? bird,
//   ) onChange;
//
//   const ParentDropDownWidget({
//     super.key,
//     required this.bird,
//     required this.onChange,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final itemState = useState<MapEntry<Bird, Marking>?>(
//       bird != null && bird!.markings.isNotEmpty ? MapEntry(bird!, bird!.markings.first) : null,
//     );
//
//     useEffect(
//       () {
//         if (bird?.id != itemState.value?.key.id) {
//           itemState.value = bird != null && bird!.markings.isNotEmpty ? MapEntry(bird!, bird!.markings.first) : null;
//         }
//
//         return null;
//       },
//       [
//         bird,
//       ],
//     );
//
//     final items = ref.watch(
//       dashboardControllerProvider.select(
//         (value) =>
//             value.bird.where((bird) => bird.markings.isNotEmpty).expand((bird) => bird.markings.map((marking) => MapEntry(bird, marking))).toList(),
//       ),
//     );
//
//     return AppLabelValueWidget(
//       label: ''.hardcoded,
//       valueWidget: AppDropDownWidget<MapEntry<Bird, Marking>>(
//         value: itemState.value,
//         items: items,
//         builder: (
//           BuildContext context,
//           int index,
//         ) {
//           return AppTextWidget(
//             items[index].value.name['ar'] ?? items[index].value.nameFirst,
//             withBackground: true,
//             backgroundVerticalPadding: AppDimensions.marginOrPadding10,
//           );
//         },
//         selectedItem: AppTextWidget(
//           itemState.value != null ? itemState.value!.value.name['ar'] ?? itemState.value!.value.nameFirst : 'غير محدد',
//           withBackground: true,
//           suffix: AppIconWidget(
//             iconData: Icons.arrow_drop_down_rounded,
//           ),
//         ),
//         onChanged: (
//           MapEntry<Bird, Marking>? value,
//         ) {
//           itemState.value = value;
//           onChange.call(value?.key);
//         },
//       ),
//     );
//   }
// }
