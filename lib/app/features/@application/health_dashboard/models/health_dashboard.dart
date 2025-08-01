// import '../../birds/birds/models/bird.dart';
// import '../../vaccines/presentaion/model/vaccine.dart';
//
// class HealthDashboard {
//   final Statistics statistics;
//   final List<UpcomingVaccine> upcomingVaccines;
//   final List<UpcomingPrevention> upcomingPreventions;
//   final List<ActiveDisease> activeDiseases;
//
//   HealthDashboard({
//     required this.statistics,
//     required this.upcomingVaccines,
//     required this.upcomingPreventions,
//     required this.activeDiseases,
//   });
//
//   factory HealthDashboard.fromJson(Map<String, dynamic> json) {
//     return HealthDashboard(
//       statistics: Statistics.fromJson(
//         json['statistics'],
//       ),
//       upcomingVaccines: (json['upcoming_vaccines'] as List?)
//               ?.map(
//                 (e) => UpcomingVaccine.fromJson(e),
//               )
//               .toList() ??
//           [],
//       upcomingPreventions: (json['upcoming_preventions'] as List?)
//               ?.map(
//                 (e) => UpcomingPrevention.fromJson(e),
//               )
//               .toList() ??
//           [],
//       activeDiseases: (json['active_diseases'] as List?)
//               ?.map(
//                 (e) => ActiveDisease.fromJson(e),
//               )
//               .toList() ??
//           [],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'statistics': statistics.toJson(),
//       'upcoming_vaccines': upcomingVaccines
//           .map(
//             (e) => e.toJson(),
//           )
//           .toList(),
//       'upcoming_preventions': upcomingPreventions
//           .map(
//             (e) => e.toJson(),
//           )
//           .toList(),
//       'active_diseases': activeDiseases
//           .map(
//             (e) => e.toJson(),
//           )
//           .toList(),
//     };
//   }
//
//   // ✅ copyWith
//   HealthDashboard copyWith({
//     Statistics? statistics,
//     List<UpcomingVaccine>? upcomingVaccines,
//     List<UpcomingPrevention>? upcomingPreventions,
//     List<ActiveDisease>? activeDiseases,
//   }) {
//     return HealthDashboard(
//       statistics: statistics ?? this.statistics,
//       upcomingVaccines: upcomingVaccines ?? this.upcomingVaccines,
//       upcomingPreventions: upcomingPreventions ?? this.upcomingPreventions,
//       activeDiseases: activeDiseases ?? this.activeDiseases,
//     );
//   }
//
//   // ✅ defaultObj
//   static HealthDashboard defaultObj() {
//     return HealthDashboard(
//       statistics: Statistics.defaultObj(),
//       upcomingVaccines: [],
//       upcomingPreventions: [],
//       activeDiseases: [],
//     );
//   }
// }
//
// class Statistics {
//   final int totalBirds;
//   final int totalVaccines;
//   final int totalPreventions;
//   final int activeDiseases;
//
//   Statistics({
//     required this.totalBirds,
//     required this.totalVaccines,
//     required this.totalPreventions,
//     required this.activeDiseases,
//   });
//
//   factory Statistics.fromJson(Map<String, dynamic> json) {
//     return Statistics(
//       totalBirds: json['total_birds'] ?? 0,
//       totalVaccines: json['total_vaccines'] ?? 0,
//       totalPreventions: json['total_preventions'] ?? 0,
//       activeDiseases: json['active_diseases'] ?? 0,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'total_birds': totalBirds,
//       'total_vaccines': totalVaccines,
//       'total_preventions': totalPreventions,
//       'active_diseases': activeDiseases,
//     };
//   }
//
//   // ✅ copyWith
//   Statistics copyWith({
//     int? totalBirds,
//     int? totalVaccines,
//     int? totalPreventions,
//     int? activeDiseases,
//   }) {
//     return Statistics(
//       totalBirds: totalBirds ?? this.totalBirds,
//       totalVaccines: totalVaccines ?? this.totalVaccines,
//       totalPreventions: totalPreventions ?? this.totalPreventions,
//       activeDiseases: activeDiseases ?? this.activeDiseases,
//     );
//   }
//
//   // ✅ defaultObj
//   static Statistics defaultObj() {
//     return Statistics(
//       totalBirds: 0,
//       totalVaccines: 0,
//       totalPreventions: 0,
//       activeDiseases: 0,
//     );
//   }
// }
//
// class UpcomingVaccine {
//   final int id;
//   final int birdId;
//   final int vaccineTypeId;
//   final DateTime dateAdministered;
//   final DateTime nextDueDate;
//   final String? notes;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final Bird bird;
//   final VaccineType vaccineType;
//
//   UpcomingVaccine({
//     required this.id,
//     required this.birdId,
//     required this.vaccineTypeId,
//     required this.dateAdministered,
//     required this.nextDueDate,
//     required this.notes,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.bird,
//     required this.vaccineType,
//   });
//
//   factory UpcomingVaccine.fromJson(Map<String, dynamic> json) {
//     return UpcomingVaccine(
//       id: json['id'] ?? 0,
//       birdId: json['bird_id'] ?? 0,
//       vaccineTypeId: json['vaccine_type_id'] ?? 0,
//       dateAdministered: DateTime.parse(
//         json['date_administered'],
//       ),
//       nextDueDate: DateTime.parse(
//         json['next_due_date'],
//       ),
//       notes: json['notes'],
//       createdAt: DateTime.parse(
//         json['created_at'],
//       ),
//       updatedAt: DateTime.parse(
//         json['updated_at'],
//       ),
//       bird: Bird.fromJson(
//         json['bird'],
//       ),
//       vaccineType: VaccineType.fromJson(
//         json['vaccine_type'],
//       ),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'bird_id': birdId,
//       'vaccine_type_id': vaccineTypeId,
//       'date_administered': dateAdministered.toIso8601String(),
//       'next_due_date': nextDueDate.toIso8601String(),
//       'notes': notes,
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//       'bird': bird.toJson(),
//       'vaccine_type': vaccineType.toJson(),
//     };
//   }
//
//   // ✅ copyWith
//   UpcomingVaccine copyWith({
//     int? id,
//     int? birdId,
//     int? vaccineTypeId,
//     DateTime? dateAdministered,
//     DateTime? nextDueDate,
//     String? notes,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     Bird? bird,
//     VaccineType? vaccineType,
//   }) {
//     return UpcomingVaccine(
//       id: id ?? this.id,
//       birdId: birdId ?? this.birdId,
//       vaccineTypeId: vaccineTypeId ?? this.vaccineTypeId,
//       dateAdministered: dateAdministered ?? this.dateAdministered,
//       nextDueDate: nextDueDate ?? this.nextDueDate,
//       notes: notes ?? this.notes,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       bird: bird ?? this.bird,
//       vaccineType: vaccineType ?? this.vaccineType,
//     );
//   }
//
//   // ✅ defaultObj
//   static UpcomingVaccine defaultObj() {
//     return UpcomingVaccine(
//       id: 0,
//       birdId: 1,
//       vaccineTypeId: 1,
//       dateAdministered: DateTime.now().subtract(Duration(days: 30)),
//       nextDueDate: DateTime.now().add(Duration(days: 150)),
//       notes: 'Routine vaccination',
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//       bird: Bird.defaultObj(),
//       vaccineType: VaccineType.defaultObj(),
//     );
//   }
// }
//
// class UpcomingPrevention {
//   final int id;
//   final int birdId;
//   final int preventionTypeId;
//   final DateTime administeredAt;
//   final DateTime nextDueDate;
//   final String? notes;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final Bird bird;
//   final PreventionType preventionType;
//
//   UpcomingPrevention({
//     required this.id,
//     required this.birdId,
//     required this.preventionTypeId,
//     required this.administeredAt,
//     required this.nextDueDate,
//     required this.notes,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.bird,
//     required this.preventionType,
//   });
//
//   factory UpcomingPrevention.fromJson(Map<String, dynamic> json) {
//     return UpcomingPrevention(
//       id: json['id'] ?? 0,
//       birdId: json['bird_id'] ?? 0,
//       preventionTypeId: json['prevention_type_id'] ?? 0,
//       administeredAt: DateTime.parse(json['administered_at']),
//       nextDueDate: DateTime.parse(json['next_due_date']),
//       notes: json['notes'],
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//       bird: Bird.fromJson(json['bird']),
//       preventionType: PreventionType.fromJson(json['prevention_type']),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'bird_id': birdId,
//       'prevention_type_id': preventionTypeId,
//       'administered_at': administeredAt.toIso8601String(),
//       'next_due_date': nextDueDate.toIso8601String(),
//       'notes': notes,
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//       'bird': bird.toJson(),
//       'prevention_type': preventionType.toJson(),
//     };
//   }
//
//   // ✅ copyWith
//   UpcomingPrevention copyWith({
//     int? id,
//     int? birdId,
//     int? preventionTypeId,
//     DateTime? administeredAt,
//     DateTime? nextDueDate,
//     String? notes,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     Bird? bird,
//     PreventionType? preventionType,
//   }) {
//     return UpcomingPrevention(
//       id: id ?? this.id,
//       birdId: birdId ?? this.birdId,
//       preventionTypeId: preventionTypeId ?? this.preventionTypeId,
//       administeredAt: administeredAt ?? this.administeredAt,
//       nextDueDate: nextDueDate ?? this.nextDueDate,
//       notes: notes ?? this.notes,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       bird: bird ?? this.bird,
//       preventionType: preventionType ?? this.preventionType,
//     );
//   }
//
//   // ✅ defaultObj
//   static UpcomingPrevention defaultObj() {
//     return UpcomingPrevention(
//       id: 0,
//       birdId: 1,
//       preventionTypeId: 1,
//       administeredAt: DateTime.now().subtract(Duration(days: 10)),
//       nextDueDate: DateTime.now().add(Duration(days: 90)),
//       notes: 'Routine prevention',
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//       bird: Bird.defaultObj(),
//       preventionType: PreventionType.defaultObj(),
//     );
//   }
// }
//
// class ActiveDisease {
//   final int id;
//   final int birdId;
//   final int diseaseTypeId;
//   final DateTime diagnosedAt;
//   final String symptoms;
//   final String treatment;
//   final DateTime nextCheckupAt;
//   final String? notes;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final Bird bird;
//   final DiseaseType diseaseType;
//
//   ActiveDisease({
//     required this.id,
//     required this.birdId,
//     required this.diseaseTypeId,
//     required this.diagnosedAt,
//     required this.symptoms,
//     required this.treatment,
//     required this.nextCheckupAt,
//     required this.notes,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.bird,
//     required this.diseaseType,
//   });
//
//   factory ActiveDisease.fromJson(Map<String, dynamic> json) {
//     return ActiveDisease(
//       id: json['id'] ?? 0,
//       birdId: json['bird_id'] ?? 0,
//       diseaseTypeId: json['disease_type_id'] ?? 0,
//       diagnosedAt: DateTime.parse(json['diagnosed_at']),
//       symptoms: json['symptoms'] ?? '',
//       treatment: json['treatment'] ?? '',
//       nextCheckupAt: DateTime.parse(json['next_checkup_at']),
//       notes: json['notes'],
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//       bird: Bird.fromJson(json['bird']),
//       diseaseType: DiseaseType.fromJson(json['disease_type']),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'bird_id': birdId,
//       'disease_type_id': diseaseTypeId,
//       'diagnosed_at': diagnosedAt.toIso8601String(),
//       'symptoms': symptoms,
//       'treatment': treatment,
//       'next_checkup_at': nextCheckupAt.toIso8601String(),
//       'notes': notes,
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//       'bird': bird.toJson(),
//       'disease_type': diseaseType.toJson(),
//     };
//   }
//
//   // ✅ copyWith
//   ActiveDisease copyWith({
//     int? id,
//     int? birdId,
//     int? diseaseTypeId,
//     DateTime? diagnosedAt,
//     String? symptoms,
//     String? treatment,
//     DateTime? nextCheckupAt,
//     String? notes,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     Bird? bird,
//     DiseaseType? diseaseType,
//   }) {
//     return ActiveDisease(
//       id: id ?? this.id,
//       birdId: birdId ?? this.birdId,
//       diseaseTypeId: diseaseTypeId ?? this.diseaseTypeId,
//       diagnosedAt: diagnosedAt ?? this.diagnosedAt,
//       symptoms: symptoms ?? this.symptoms,
//       treatment: treatment ?? this.treatment,
//       nextCheckupAt: nextCheckupAt ?? this.nextCheckupAt,
//       notes: notes ?? this.notes,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       bird: bird ?? this.bird,
//       diseaseType: diseaseType ?? this.diseaseType,
//     );
//   }
//
//   // ✅ defaultObj
//   static ActiveDisease defaultObj() {
//     return ActiveDisease(
//       id: 0,
//       birdId: 1,
//       diseaseTypeId: 1,
//       diagnosedAt: DateTime.now().subtract(Duration(days: 5)),
//       symptoms: 'Fever, loss of appetite',
//       treatment: 'Antibiotics',
//       nextCheckupAt: DateTime.now().add(Duration(days: 7)),
//       notes: 'Monitor closely',
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//       bird: Bird.defaultObj(),
//       diseaseType: DiseaseType.defaultObj(),
//     );
//   }
// }
