import '../../../../diseases/data/models/remote/request/disease_upsert_request_dto.dart';
import '../../../../diseases/data/models/remote/response/disease_grouped_response_dto.dart';
import '../../../../diseases/models/disease.dart';

extension DiseaseGroupedResponseListMapper on List<DiseaseGroupedResponseDto> {
  List<Disease> toDomain() {
    final List<Disease> flatList = [];
    for (var typeGroup in this) {
      for (var adminGroup in typeGroup.administeredGroups) {
        for (var nextDueGroup in adminGroup.nextDueGroups) {
          flatList.addAll(nextDueGroup.records);
        }
      }
    }
    return flatList;
  }
}

extension DiseaseUpsertDataMapper on Disease {
  DiseaseUpsertRequestDto toDto({required List<int> birdIds}) {
    return DiseaseUpsertRequestDto(
      id: id,
      birdIds: birdIds,
      diseaseTypeId: diseaseTypeId ?? 0,
      diagnosedAt: diagnosedAt?.toIso8601String() ?? '',
      symptoms: symptoms ?? '',
      treatment: treatment ?? '',
      dosage: dosage,
      frequency: frequency,
      nextCheckupAt: nextCheckupAt?.toIso8601String(),
      endDate: endDate?.toIso8601String(),
      notes: notes,
    );
  }
}
