import 'package:flutter/material.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';

import '../view_models/bird_view_model.dart';

@immutable
class BirdsSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final String? sex;
  final bool? isTester;
  final List<BirdViewModel> viewModels;
  final List<BirdViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<int> selectedIds;
  final int? isFoster;

  const BirdsSheetUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.search,
    required this.sex,
    required this.isTester,
    required this.viewModels,
    required this.selectedViewModels,
    required this.isSelectionModeEnabled,
    required this.isSingleSelectionMode,
    required this.selectedIds,
    this.isFoster,
  });

  static BirdsSheetUiState defaultObj() => BirdsSheetUiState(
        isLoading: false,
        isPaging: false,
        paging: Paging.defaultObj().copyWith(
          pageSize: 15,
        ),
        search: '',
        sex: '',
        isTester: null,
        viewModels: [],
        selectedViewModels: [],
        isSelectionModeEnabled: false,
        isSingleSelectionMode: false,
        selectedIds: [],
        isFoster: null,
      );

  BirdsSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    String? sex,
    bool? isTester,
    List<BirdViewModel>? viewModels,
    List<BirdViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<int>? selectedIds,
    int? isFoster,
  }) =>
      BirdsSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        sex: sex ?? this.sex,
        isTester: isTester ?? this.isTester,
        viewModels: viewModels ?? this.viewModels,
        selectedViewModels: selectedViewModels ?? this.selectedViewModels,
        isSelectionModeEnabled: isSelectionModeEnabled ?? this.isSelectionModeEnabled,
        isSingleSelectionMode: isSingleSelectionMode ?? this.isSingleSelectionMode,
        selectedIds: selectedIds ?? this.selectedIds,
        isFoster: isFoster ?? this.isFoster,
      );
}
