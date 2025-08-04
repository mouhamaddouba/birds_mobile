import 'package:flutter/material.dart';
import 'package:bird_matching_app/app/core/network_response/network_response.dart';
import '../view_models/vaccine_view_model.dart';

class VaccinesUiState {
  final bool isLoading;
  final List<VaccineViewModel> viewModels;
  final bool isPaging;
  final bool isSearching;
  final Paging paging;
  final String search;
  final ScrollController scrollController;
  final int? birdIdFilter;

  VaccinesUiState({
    required this.isLoading,
    required this.viewModels,
    required this.isPaging,
    required this.isSearching,
    required this.paging,
    required this.search,
    required this.scrollController,
    required this.birdIdFilter,
  });

  VaccinesUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: [],
          isPaging: false,
          isSearching: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          search: '',
          scrollController: ScrollController(),
          birdIdFilter: null,
        );

  VaccinesUiState copyWith({
    bool? isLoading,
    List<VaccineViewModel>? viewModels,
    bool? isPaging,
    bool? isSearching,
    bool? showDelivery,
    Paging? paging,
    String? search,
    ScrollController? scrollController,
    int? birdIdFilter,
    bool clearBirdIdFilter = false,
  }) =>
      VaccinesUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        isPaging: isPaging ?? this.isPaging,
        isSearching: isSearching ?? this.isSearching,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        scrollController: scrollController ?? this.scrollController,
        birdIdFilter: clearBirdIdFilter ? null : birdIdFilter ?? this.birdIdFilter,
      );
}
