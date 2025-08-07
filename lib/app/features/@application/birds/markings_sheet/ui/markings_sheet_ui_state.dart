import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:bird_matching_app/app/core/network_response/network_response.dart';

import '../view_models/marking_view_model.dart';

@immutable
class MarkingsSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final List<MarkingViewModel> viewModels;
  final List<MarkingViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<int> selectedIds;
  final List<MarkingViewModel> searchViewModels;

  const MarkingsSheetUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.search,
    required this.viewModels,
    required this.selectedViewModels,
    required this.isSelectionModeEnabled,
    required this.isSingleSelectionMode,
    required this.selectedIds,
    required this.searchViewModels,
  });

  static MarkingsSheetUiState defaultObj() => MarkingsSheetUiState(
        isLoading: false,
        isPaging: false,
        paging: Paging.defaultObj().copyWith(
          pageSize: 15,
        ),
        search: '',
        viewModels: [],
        selectedViewModels: [],
        isSelectionModeEnabled: false,
        isSingleSelectionMode: false,
        selectedIds: [],
        searchViewModels: [],
      );

  MarkingsSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    List<MarkingViewModel>? viewModels,
    List<MarkingViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<int>? selectedIds,
    List<MarkingViewModel>? searchViewModels,
  }) =>
      MarkingsSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        viewModels: viewModels ?? this.viewModels,
        selectedViewModels: selectedViewModels ?? this.selectedViewModels,
        isSelectionModeEnabled: isSelectionModeEnabled ?? this.isSelectionModeEnabled,
        isSingleSelectionMode: isSingleSelectionMode ?? this.isSingleSelectionMode,
        selectedIds: selectedIds ?? this.selectedIds,
        searchViewModels: searchViewModels ?? this.searchViewModels,
      );
}
