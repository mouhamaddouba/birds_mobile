import '../../../models/health_dashboard.dart';

class HealthDashboardUiState {
  final bool isLoading;
  final Statistics statistics;
  final List<UpcomingVaccine> upcomingVaccines;
  final List<UpcomingPrevention> upcomingPreventions;
  final List<ActiveDisease> activeDiseases;

  HealthDashboardUiState({
    required this.isLoading,
    required this.statistics,
    required this.upcomingVaccines,
    required this.upcomingPreventions,
    required this.activeDiseases,
  });

  HealthDashboardUiState.defaultObj()
      : this(
          isLoading: true,
          statistics: Statistics.defaultObj(),
          upcomingVaccines: [],
          upcomingPreventions: [],
          activeDiseases: [],
        );

  HealthDashboardUiState copyWith({
    bool? isLoading,
    Statistics? statistics,
    List<UpcomingVaccine>? upcomingVaccines,
    List<UpcomingPrevention>? upcomingPreventions,
    List<ActiveDisease>? activeDiseases,
  }) =>
      HealthDashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        statistics: statistics ?? this.statistics,
        upcomingVaccines: upcomingVaccines ?? this.upcomingVaccines,
        upcomingPreventions: upcomingPreventions ?? this.upcomingPreventions,
        activeDiseases: activeDiseases ?? this.activeDiseases,
      );
}
