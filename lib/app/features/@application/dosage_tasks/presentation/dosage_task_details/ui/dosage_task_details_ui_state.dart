import '../../../domain/models/dosage_task.dart';

class DosageTaskDetailsUiState {
  final bool isLoading;
  final DosageTask task;
  final bool isStatusChanging;

  DosageTaskDetailsUiState({
    required this.isLoading,
    required this.task,
    required this.isStatusChanging,
  });

  DosageTaskDetailsUiState.defaultObj()
      : this(
          isLoading: true,
          task: DosageTask.defaultObj(),
          isStatusChanging: false,
        );

  DosageTaskDetailsUiState copyWith({
    bool? isLoading,
    DosageTask? task,
    bool? isStatusChanging,
  }) =>
      DosageTaskDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        task: task ?? this.task,
        isStatusChanging: isStatusChanging ?? this.isStatusChanging,
      );
}
