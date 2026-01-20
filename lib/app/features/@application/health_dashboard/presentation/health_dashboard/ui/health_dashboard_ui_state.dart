import '../../../models/health_dashboard.dart';
import '../../../models/health_info.dart';
import '../../../../birds/birds/models/bird.dart';

class HealthDashboardUiState {
  final bool isLoading;
  final Statistics statistics;
  final List<UpcomingVaccine> upcomingVaccines;
  final List<UpcomingPrevention> upcomingPreventions;
  final List<ActiveDisease> activeDiseases;
  final HealthInfo healthInfo;
  final Bird? bird;
  final int? birdId;

  HealthDashboardUiState({
    required this.isLoading,
    required this.statistics,
    required this.upcomingVaccines,
    required this.upcomingPreventions,
    required this.activeDiseases,
    required this.healthInfo,
    this.bird,
    this.birdId,
  });

  HealthDashboardUiState.defaultObj()
      : this(
          isLoading: true,
          statistics: Statistics.defaultObj(),
          upcomingVaccines: [],
          upcomingPreventions: [],
          activeDiseases: [],
          healthInfo: HealthInfo.defaultObj(),
          bird: null,
          birdId: null,
        );

  HealthDashboardUiState copyWith({
    bool? isLoading,
    Statistics? statistics,
    List<UpcomingVaccine>? upcomingVaccines,
    List<UpcomingPrevention>? upcomingPreventions,
    List<ActiveDisease>? activeDiseases,
    HealthInfo? healthInfo,
    Bird? bird,
    int? birdId,
    bool clearBird = false,
  }) =>
      HealthDashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        statistics: statistics ?? this.statistics,
        upcomingVaccines: upcomingVaccines ?? this.upcomingVaccines,
        upcomingPreventions: upcomingPreventions ?? this.upcomingPreventions,
        activeDiseases: activeDiseases ?? this.activeDiseases,
        healthInfo: healthInfo ?? this.healthInfo,
        bird: clearBird ? null : bird ?? this.bird,
        birdId: clearBird ? null : birdId ?? this.birdId,
      );
}
