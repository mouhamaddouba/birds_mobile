class HealthDashboardUiState {
  final bool isLoading;

  HealthDashboardUiState({
    required this.isLoading,
  });

  HealthDashboardUiState.defaultObj()
      : this(
          isLoading: true,
        );

  HealthDashboardUiState copyWith({
    bool? isLoading,
  }) =>
      HealthDashboardUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
