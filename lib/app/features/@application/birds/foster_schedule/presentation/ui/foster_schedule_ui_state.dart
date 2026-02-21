import 'package:birds_mobile/app/features/@application/birds/foster_schedule/data/models/foster_schedule_response.dart';

class FosterScheduleUiState {
  final bool isLoading;
  final bool isFetchingDates;
  final List<FosterScheduleItem> fosterBirds;
  final bool isAddingDate;
  final bool isRemovingDate;
  final bool isReleasingEgg;

  const FosterScheduleUiState({
    this.isLoading = false,
    this.isFetchingDates = false,
    this.fosterBirds = const [],
    this.isAddingDate = false,
    this.isRemovingDate = false,
    this.isReleasingEgg = false,
  });

  factory FosterScheduleUiState.defaultObj() {
    return const FosterScheduleUiState();
  }

  FosterScheduleUiState copyWith({
    bool? isLoading,
    List<FosterScheduleItem>? fosterBirds,
    bool? isFetchingDates,
    bool? isAddingDate,
    bool? isRemovingDate,
    bool? isReleasingEgg,
  }) {
    return FosterScheduleUiState(
      isLoading: isLoading ?? this.isLoading,
      fosterBirds: fosterBirds ?? this.fosterBirds,
      isFetchingDates: isFetchingDates ?? this.isFetchingDates,
      isAddingDate: isAddingDate ?? this.isAddingDate,
      isRemovingDate: isRemovingDate ?? this.isRemovingDate,
      isReleasingEgg: isReleasingEgg ?? this.isReleasingEgg,
    );
  }
}
