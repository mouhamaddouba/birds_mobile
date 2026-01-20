import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';

import '../../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../view_models/color_view_model.dart';

@immutable
class ColorsSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final List<ColorViewModel> viewModels;
  final List<ColorViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<int> selectedIds;
  final List<ColorModel> colors;
  final List<ColorViewModel> searchViewModels;
  final bool isColorModifier;

  const ColorsSheetUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.search,
    required this.viewModels,
    required this.selectedViewModels,
    required this.isSelectionModeEnabled,
    required this.isSingleSelectionMode,
    required this.selectedIds,
    required this.colors,
    required this.searchViewModels,
    required this.isColorModifier,
  });

  static ColorsSheetUiState defaultObj() => ColorsSheetUiState(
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
        colors: [],
        searchViewModels: [],
        isColorModifier: false,
      );

  ColorsSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    List<ColorViewModel>? viewModels,
    List<ColorViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<int>? selectedIds,
    List<ColorModel>? colors,
    List<ColorViewModel>? searchViewModels,
    bool? isColorModifier,
  }) =>
      ColorsSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        viewModels: viewModels ?? this.viewModels,
        selectedViewModels: selectedViewModels ?? this.selectedViewModels,
        isSelectionModeEnabled: isSelectionModeEnabled ?? this.isSelectionModeEnabled,
        isSingleSelectionMode: isSingleSelectionMode ?? this.isSingleSelectionMode,
        selectedIds: selectedIds ?? this.selectedIds,
        colors: colors ?? this.colors,
        searchViewModels: searchViewModels ?? this.searchViewModels,
        isColorModifier: isColorModifier ?? this.isColorModifier,
      );
}
