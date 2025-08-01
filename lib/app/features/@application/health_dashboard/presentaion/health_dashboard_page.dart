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
//       appBar: AppBar(
//         title: Text(
//           'إدارة الصحة',
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Section 1: Statistics Cards
//             SingleChildScrollView(
//               padding: EdgeInsetsDirectional.symmetric(
//                 horizontal: AppDimensions.marginOrPadding10,
//               ),
//               scrollDirection: Axis.horizontal,
//               child: Wrap(
//                 spacing: AppDimensions.marginOrPadding10,
//                 children: [
//                   StatisticCard(
//                     title: context.localization.activeDiseases,
//                     value: '0',
//                     color: Colors.orange,
//                     icon: Icons.warning_amber_outlined,
//                   ),
//                   StatisticCard(
//                     title: context.localization.totalPrevention,
//                     value: '0',
//                     color: Colors.cyan,
//                     icon: Icons.shield,
//                   ),
//                   StatisticCard(
//                     title: context.localization.totalVaccinations,
//                     value: '1',
//                     color: Colors.green,
//                     icon: Icons.vaccines,
//                   ),
//                   StatisticCard(
//                     title: context.localization.totalBirds,
//                     value: '5',
//                     color: Colors.blue,
//                     icon: Icons.pets,
//                   ),
//                 ],
//               ),
//             ),
//
//             // Space
//             Gap(
//               AppDimensions.marginOrPadding20,
//             ),
//
//             // Section 2: Quick Actions
//             AppTextWidget(
//               context.localization.quickActions,
//               fontSize: AppDimensions.fontSize18,
//               fontWeight: FontWeight.bold,
//             ),
//
//             // Space
//             Gap(AppDimensions.marginOrPadding10),
//
//             //
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 QuickAction(
//                   text: context.localization.addDiseaseRecord,
//                   icon: Icons.medical_services,
//                   color: Colors.amber,
//                 ),
//                 QuickAction(
//                   text: context.localization.addVaccinationRecord,
//                   icon: Icons.shield,
//                   color: Colors.cyan,
//                 ),
//                 QuickAction(
//                   text: context.localization.addPreventionRecord,
//                   icon: Icons.vaccines,
//                   color: Colors.green,
//                 ),
//               ],
//             ),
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
// // Component: Statistic Card
// class StatisticCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final Color color;
//   final IconData icon;
//
//   StatisticCard({
//     required this.title,
//     required this.value,
//     required this.color,
//     required this.icon,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         decoration: BoxDecoration(
//           color: color,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         padding: EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white, size: 32),
//             SizedBox(height: 8),
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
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
