import '../../../models/health_dashboard.dart';
import '../../../models/health_info.dart';

class HealthDashboardUiState {
  final bool isLoading;
  final Statistics statistics;
  final List<UpcomingVaccine> upcomingVaccines;
  final List<UpcomingPrevention> upcomingPreventions;
  final List<ActiveDisease> activeDiseases;
  final HealthInfo healthInfo;

  HealthDashboardUiState({
    required this.isLoading,
    required this.statistics,
    required this.upcomingVaccines,
    required this.upcomingPreventions,
    required this.activeDiseases,
    required this.healthInfo,
  });

  HealthDashboardUiState.defaultObj()
      : this(
          isLoading: true,
          statistics: Statistics.defaultObj(),
          upcomingVaccines: [],
          upcomingPreventions: [],
          activeDiseases: [],
          healthInfo: HealthInfo.defaultObj(),
        );

  HealthDashboardUiState copyWith({
    bool? isLoading,
    Statistics? statistics,
    List<UpcomingVaccine>? upcomingVaccines,
    List<UpcomingPrevention>? upcomingPreventions,
    List<ActiveDisease>? activeDiseases,
    HealthInfo? healthInfo,
  }) =>
      HealthDashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        statistics: statistics ?? this.statistics,
        upcomingVaccines: upcomingVaccines ?? this.upcomingVaccines,
        upcomingPreventions: upcomingPreventions ?? this.upcomingPreventions,
        activeDiseases: activeDiseases ?? this.activeDiseases,
        healthInfo: healthInfo ?? this.healthInfo,
      );
}
