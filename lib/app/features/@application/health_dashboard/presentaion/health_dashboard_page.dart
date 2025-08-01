// import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
// import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
//
// import '../../../../global_widgets/app_text_widget.dart';
//
// class HealthDashboardPage extends StatelessWidget {
//   const HealthDashboardPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//
//
//             // Section 2: Quick Actions
//
//             SizedBox(height: 20),
//
//             // Section 3: Empty Lists
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 EmptyList(
//                   title: context.localization.activeDiseases,
//                   message: context.localization.noFound,
//                 ),
//                 EmptyList(
//                   title: 'الوقايات القادمة',
//                   message: context.localization.noFound,
//                 ),
//                 EmptyList(
//                   title: 'اللقاحات القادمة',
//                   message: context.localization.noFound,
//                   additionalInfo: '''
//                     (2025) سبتمبر
//                     الكالميديا
//                     تاريخ الاستحقاق: 20-10-2025
//                   ''',
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
// // Component: Quick Action Button
// class QuickAction extends StatelessWidget {
//   final String text;
//   final IconData icon;
//   final Color color;
//
//   QuickAction({
//     required this.text,
//     required this.icon,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: ElevatedButton(
//         onPressed: () {},
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white),
//             SizedBox(width: 8),
//             Text(
//               text,
//               style: TextStyle(color: Colors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // Component: Empty List
// class EmptyList extends StatelessWidget {
//   final String title;
//   final String message;
//   final String? additionalInfo;
//
//   const EmptyList({
//     super.key,
//     required this.title,
//     required this.message,
//     this.additionalInfo,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Spacer(),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text('عرض الكل'),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),
//               Text(message),
//               if (additionalInfo != null)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8.0),
//                   child: Text(additionalInfo!),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
