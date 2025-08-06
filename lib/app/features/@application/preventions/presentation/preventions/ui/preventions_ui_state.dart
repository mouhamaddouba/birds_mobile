import 'package:flutter/cupertino.dart';

import '../../../../../../core/network_response/network_response.dart';
import '../../../../birds/birds/models/bird.dart';
import '../view_models/prevention_view_model.dart';

class PreventionsUiState {
  final bool isLoading;
  final List<PreventionViewModel> viewModels;
  final bool isPaging;
  final bool isSearching;
  final Paging paging;
  final String search;
  final ScrollController scrollController;
  final int? birdIdFilter;
  final Bird? bird;

  PreventionsUiState({
    required this.isLoading,
    required this.viewModels,
    required this.isPaging,
    required this.isSearching,
    required this.paging,
    required this.search,
    required this.scrollController,
    required this.birdIdFilter,
    required this.bird,
  });

  PreventionsUiState.defaultObj()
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
          bird: null,
        );

  PreventionsUiState copyWith({
    bool? isLoading,
    List<PreventionViewModel>? viewModels,
    bool? isPaging,
    bool? isSearching,
    bool? showDelivery,
    Paging? paging,
    String? search,
    ScrollController? scrollController,
    int? birdIdFilter,
    bool clearBirdIdFilter = false,
    Bird? bird,
  }) =>
      PreventionsUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        isPaging: isPaging ?? this.isPaging,
        isSearching: isSearching ?? this.isSearching,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        scrollController: scrollController ?? this.scrollController,
        birdIdFilter: clearBirdIdFilter ? null : birdIdFilter ?? this.birdIdFilter,
        bird: bird ?? this.bird,
      );
}
