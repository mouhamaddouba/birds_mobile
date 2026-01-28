import '../../../data/models/remote/request/vaccine_upsert_request_dto.dart';
import '../../../data/models/remote/response/vaccine_grouped_response_dto.dart';
import '../../../presentaion/model/vaccine.dart';

extension VaccineGroupedResponseListMapper on List<VaccineGroupedResponseDto> {
  List<Vaccine> toDomain() {
    final List<Vaccine> flatList = [];
    for (var typeGroup in this) {
      for (var adminGroup in typeGroup.administeredGroups) {
        for (var nextDueGroup in adminGroup.nextDueGroups) {
          flatList.addAll(nextDueGroup.records);
        }
      }
    }
    // Sort by administeredAt descending by default if needed, or keep API order?
    // API order is likely grouped, so flattening might lose grouping benefit if not careful.
    // For now we just flatten as requested for UI compatibility.
    return flatList;
  }
}

extension VaccineUpsertDataMapper on Vaccine {
  VaccineUpsertRequestDto toDto({required List<int> birdIds}) {
    return VaccineUpsertRequestDto(
      id: id,
      birdIds: birdIds,
      vaccineTypeId: vaccineTypeId ?? 0,
      administeredAt: administeredAt?.toIso8601String().split('T').first ?? '', // Format as YYYY-MM-DD
      frequency: frequency,
      endDate: endDate?.toIso8601String().split('T').first, // Format as YYYY-MM-DD
      notes: notes,
    );
  }
}
