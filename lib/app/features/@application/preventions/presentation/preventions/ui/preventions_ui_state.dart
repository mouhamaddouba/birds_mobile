import 'package:flutter/cupertino.dart';

import '../../../../../../core/network_response/network_response.dart';
import '../../../../birds/birds/models/bird.dart';
import '../view_models/prevention_view_model.dart';
import '../../../data/models/remote/response/prevention_grouped_response_dto.dart';

class PreventionsUiState {
  final bool isLoading;
  final List<PreventionViewModel> viewModels;
  final List<PreventionGroupedResponseDto> groupedData;
  final bool isPaging;
  final bool isSearching;
  final Paging paging;
  final String search;
  final ScrollController scrollController;
  final int? birdIdFilter;
  final Bird? bird;
  final Set<String> expandedTypeIds;
  final Set<String> expandedAdminDates;
  final Set<String> expandedNextDueDates;

  PreventionsUiState({
    required this.isLoading,
    required this.viewModels,
    required this.groupedData,
    required this.isPaging,
    required this.isSearching,
    required this.paging,
    required this.search,
    required this.scrollController,
    required this.birdIdFilter,
    required this.bird,
    required this.expandedTypeIds,
    required this.expandedAdminDates,
    required this.expandedNextDueDates,
  });

  PreventionsUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: [],
          groupedData: [],
          isPaging: false,
          isSearching: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          search: '',
          scrollController: ScrollController(),
          birdIdFilter: null,
          bird: null,
          expandedTypeIds: {},
          expandedAdminDates: {},
          expandedNextDueDates: {},
        );

  PreventionsUiState copyWith({
    bool? isLoading,
    List<PreventionViewModel>? viewModels,
    List<PreventionGroupedResponseDto>? groupedData,
    bool? isPaging,
    bool? isSearching,
    bool? showDelivery,
    Paging? paging,
    String? search,
    ScrollController? scrollController,
    int? birdIdFilter,
    bool clearBirdIdFilter = false,
    Bird? bird,
    Set<String>? expandedTypeIds,
    Set<String>? expandedAdminDates,
    Set<String>? expandedNextDueDates,
  }) =>
      PreventionsUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        groupedData: groupedData ?? this.groupedData,
        isPaging: isPaging ?? this.isPaging,
        isSearching: isSearching ?? this.isSearching,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        scrollController: scrollController ?? this.scrollController,
        birdIdFilter: clearBirdIdFilter ? null : birdIdFilter ?? this.birdIdFilter,
        bird: bird ?? this.bird,
        expandedTypeIds: expandedTypeIds ?? this.expandedTypeIds,
        expandedAdminDates: expandedAdminDates ?? this.expandedAdminDates,
        expandedNextDueDates: expandedNextDueDates ?? this.expandedNextDueDates,
      );
}
