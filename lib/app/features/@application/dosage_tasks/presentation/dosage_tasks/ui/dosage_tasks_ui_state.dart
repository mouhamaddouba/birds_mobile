import 'package:flutter/cupertino.dart';

import '../../../domain/models/dosage_task.dart';
import '../view_models/dosage_task_view_model.dart';

class DosageTasksUiState {
  final bool isLoading;
  final List<DosageTaskViewModel> viewModels;
  final DosageTaskStats stats;
  final String? statusFilter;
  final String? dateFrom;
  final String? dateTo;
  final int currentPage;
  final int lastPage;
  final int total;
  final bool isPaging;
  final ScrollController scrollController;

  DosageTasksUiState({
    required this.isLoading,
    required this.viewModels,
    required this.stats,
    required this.statusFilter,
    required this.dateFrom,
    required this.dateTo,
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.isPaging,
    required this.scrollController,
  });

  DosageTasksUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: [],
          stats: DosageTaskStats.defaultObj(),
          statusFilter: null,
          dateFrom: null,
          dateTo: null,
          currentPage: 1,
          lastPage: 1,
          total: 0,
          isPaging: false,
          scrollController: ScrollController(),
        );

  DosageTasksUiState copyWith({
    bool? isLoading,
    List<DosageTaskViewModel>? viewModels,
    DosageTaskStats? stats,
    String? statusFilter,
    bool clearStatusFilter = false,
    String? dateFrom,
    bool clearDateFrom = false,
    String? dateTo,
    bool clearDateTo = false,
    int? currentPage,
    int? lastPage,
    int? total,
    bool? isPaging,
    ScrollController? scrollController,
  }) =>
      DosageTasksUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        stats: stats ?? this.stats,
        statusFilter: clearStatusFilter ? null : statusFilter ?? this.statusFilter,
        dateFrom: clearDateFrom ? null : dateFrom ?? this.dateFrom,
        dateTo: clearDateTo ? null : dateTo ?? this.dateTo,
        currentPage: currentPage ?? this.currentPage,
        lastPage: lastPage ?? this.lastPage,
        total: total ?? this.total,
        isPaging: isPaging ?? this.isPaging,
        scrollController: scrollController ?? this.scrollController,
      );
}
