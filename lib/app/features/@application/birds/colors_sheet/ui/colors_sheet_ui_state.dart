import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:bird_matching_app/app/core/network_response/network_response.dart';

import '../../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../view_models/color_view_model.dart';

@immutable
class ColorsSheetUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final String? search;
  final String? sex;
  final bool? isTester;
  final List<ColorViewModel> viewModels;
  final List<ColorViewModel> selectedViewModels;
  final bool isSelectionModeEnabled;
  final bool isSingleSelectionMode;
  final List<int> selectedIds;
  final List<ColorModel> colors;

  const ColorsSheetUiState({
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
    required this.colors,
  });

  static ColorsSheetUiState defaultObj() => ColorsSheetUiState(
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
    colors: [],
      );

  ColorsSheetUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    String? search,
    String? sex,
    bool? isTester,
    List<ColorViewModel>? viewModels,
    List<ColorViewModel>? selectedViewModels,
    bool? isSelectionModeEnabled,
    bool? isSingleSelectionMode,
    List<int>? selectedIds,
    List<ColorModel>? colors,
  }) =>
      ColorsSheetUiState(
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
        colors: colors ?? this.colors,
      );
}
