import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';

import '../view_models/pattern_view_model.dart';

@immutable
class PatternsSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final List<PatternViewModel> viewModels;
  final List<PatternViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<int> selectedIds;
  final List<PatternViewModel> searchViewModels;

  const PatternsSheetUiState({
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

  static PatternsSheetUiState defaultObj() => PatternsSheetUiState(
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

  PatternsSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    List<PatternViewModel>? viewModels,
    List<PatternViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<int>? selectedIds,
    List<PatternViewModel>? searchViewModels,
  }) =>
      PatternsSheetUiState(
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
