import '../../diseases/models/disease.dart';
import '../../preventions/models/prevention.dart';
import '../../vaccines/presentaion/model/vaccine.dart';

class HealthInfo {
  final List<VaccineType> vaccineTypes;
  final List<DiseaseType> diseaseTypes;
  final List<PreventionType> preventionTypes;

  HealthInfo({
    required this.vaccineTypes,
    required this.diseaseTypes,
    required this.preventionTypes,
  });

  static HealthInfo defaultObj() {
    return HealthInfo(
      vaccineTypes: [],
      diseaseTypes:  [],
      preventionTypes:  [],
    );
  }

  factory HealthInfo.fromJson(Map<String, dynamic> json) {
    final vaccines = json['vaccine_types'] as List<dynamic>;
    final diseases = json['disease_types'] as List<dynamic>;
    final preventions = json['prevention_types'] as List<dynamic>;

    return HealthInfo(
      vaccineTypes: json['vaccine_types'] == null ? [] : vaccines.map((e) => VaccineType.fromJson(e)).toList(),
      diseaseTypes: json['disease_types'] == null ? [] : diseases.map((e) => DiseaseType.fromJson(e)).toList(),
      preventionTypes: json['prevention_types'] == null ? [] : preventions.map((e) => PreventionType.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vaccine_types': vaccineTypes.map((e) => e.toJson()).toList(),
      'disease_types': diseaseTypes.map((e) => e.toJson()).toList(),
      'prevention_types': preventionTypes.map((e) => e.toJson()).toList(),
    };
  }
}
