import 'dosage_task.dart';

/// Response wrapper for the paginated dosage tasks list endpoint.
class DosageTasksResponse {
  final List<DosageTask> tasks;
  final DosageTaskStats stats;
  final int currentPage;
  final int lastPage;
  final int total;

  DosageTasksResponse({
    required this.tasks,
    required this.stats,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  factory DosageTasksResponse.fromJson(Map<String, dynamic> json) {
    final tasksRaw = json['tasks'];

    late List<DosageTask> tasks;
    int currentPage = 1;
    int lastPage = 1;
    int total = 0;

    if (tasksRaw is Map<String, dynamic>) {
      // Laravel paginator: { data: [...], current_page, last_page, total }
      final dataField = tasksRaw['data'];
      final Iterable dataIterable;

      if (dataField is List) {
        dataIterable = dataField;
      } else if (dataField is Map) {
        dataIterable = dataField.values;
      } else {
        dataIterable = [];
      }

      tasks = dataIterable.map((e) => DosageTask.fromJson(e as Map<String, dynamic>)).toList();
      currentPage = tasksRaw['current_page'] as int? ?? 1;
      lastPage = tasksRaw['last_page'] as int? ?? 1;
      total = tasksRaw['total'] as int? ?? 0;
    } else if (tasksRaw is List) {
      // Flat list: [ {...}, {...} ]
      tasks = tasksRaw.map((e) => DosageTask.fromJson(e as Map<String, dynamic>)).toList();
      total = tasks.length;
    } else {
      tasks = [];
    }

    return DosageTasksResponse(
      tasks: tasks,
      stats: json['stats'] != null ? DosageTaskStats.fromJson(json['stats'] as Map<String, dynamic>) : DosageTaskStats.defaultObj(),
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tasks': {
        'data': tasks.map((e) => e.toJson()).toList(),
        'current_page': currentPage,
        'last_page': lastPage,
        'total': total,
      },
      'stats': stats.toJson(),
    };
  }

  static DosageTasksResponse defaultObj() {
    return DosageTasksResponse(
      tasks: [],
      stats: DosageTaskStats.defaultObj(),
      currentPage: 1,
      lastPage: 1,
      total: 0,
    );
  }
}
