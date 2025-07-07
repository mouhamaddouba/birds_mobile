import '../../../../../../core/network_response/network_response.dart';
import '../../../core/constants/enums/notifications_type_topic_enum.dart';
import '../view_models/notification_view_model.dart';

class NotificationsUiState {
  final List<NotificationViewModel> viewModels;
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final NotificationsTypeTopicEnum typeTopicEnum;
  final String search;
  final bool withDeleted;

  NotificationsUiState({
    required this.isLoading,
    required this.isPaging,
    required this.viewModels,
    required this.paging,
    required this.typeTopicEnum,
    required this.search,
    required this.withDeleted,
  });

  NotificationsUiState.defaultObj()
      : this(
          isLoading: true,
          isPaging: false,
          viewModels: [],
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          typeTopicEnum: NotificationsTypeTopicEnum.all,
          search: '',
          withDeleted: false,
        );

  NotificationsUiState copyWith({
    List<NotificationViewModel>? viewModels,
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    NotificationsTypeTopicEnum? typeTopicEnum,
    String? search,
    bool? withDeleted,
  }) =>
      NotificationsUiState(
        viewModels: viewModels ?? this.viewModels,
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        typeTopicEnum: typeTopicEnum ?? this.typeTopicEnum,
        search: search ?? this.search,
        withDeleted: withDeleted ?? this.withDeleted,
      );
}
