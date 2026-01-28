import '../../../../preventions/data/models/remote/request/prevention_upsert_request_dto.dart';
import '../../../../preventions/data/models/remote/response/prevention_grouped_response_dto.dart';
import '../../../../preventions/models/prevention.dart';

extension PreventionGroupedResponseListMapper on List<PreventionGroupedResponseDto> {
  List<Prevention> toDomain() {
    final List<Prevention> flatList = [];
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

extension PreventionUpsertDataMapper on Prevention {
  PreventionUpsertRequestDto toDto({required List<int> birdIds}) {
    return PreventionUpsertRequestDto(
      id: id,
      birdIds: birdIds,
      preventionTypeId: preventionTypeId,
      administeredAt: administeredAt?.toIso8601String().split('T').first ?? '', // Format as YYYY-MM-DD
      dosage: dosage,
      frequency: frequency,
      endDate: endDate?.toIso8601String().split('T').first, // Format as YYYY-MM-DD
      notes: notes,
    );
  }
}
