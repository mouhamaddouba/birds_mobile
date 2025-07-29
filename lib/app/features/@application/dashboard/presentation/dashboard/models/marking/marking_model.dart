// import 'package:collection/collection.dart';
//
// class MarkingModel {
//   final int id;
//   final Map<String, String> name;
//   final String createdAt;
//   final String updatedAt;
//
//   MarkingModel({
//     required this.id,
//     required this.name,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   MarkingModel.defaultObj()
//       : this(
//           id: 0,
//           name: {},
//           createdAt: '',
//           updatedAt: '',
//         );
//
//   MarkingModel copyWith({
//     int? id,
//     Map<String, String>? name,
//     String? createdAt,
//     String? updatedAt,
//   }) =>
//       MarkingModel(
//         id: id ?? this.id,
//         name: name ?? this.name,
//         createdAt: createdAt ?? this.createdAt,
//         updatedAt: updatedAt ?? this.updatedAt,
//       );
//
//   factory MarkingModel.fromJson(Map<String, dynamic> json) {
//     return MarkingModel(
//       id: json['id'] as int,
//       name: Map<String, String>.from(json['name'] as Map),
//       createdAt: json['created_at'] as String,
//       updatedAt: json['updated_at'] as String,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'name': name,
//         'created_at': createdAt,
//         'updated_at': updatedAt,
//       };
//
//   static List<MarkingModel> fromKey(
//     List<MarkingModel> markings,
//     List<int> ids,
//   ) =>
//       markings
//           .where(
//             (element) => ids.contains(element.id),
//           )
//           .toList();
// }
