import '../../../domain/entities/notification.dart';

class NotificationDetailsUiState {
  final bool isLoading;
  final Notification notification;
  final int id;

  NotificationDetailsUiState({
    required this.isLoading,
    required this.notification,
    required this.id,
  });

  NotificationDetailsUiState.defaultObj()
      : this(
          isLoading: true,
          notification: Notification.defaultObj(),
          id: 0,
        );

  NotificationDetailsUiState copyWith({
    bool? isLoading,
    Notification? notification,
    int? id,
  }) =>
      NotificationDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        notification: notification ?? this.notification,
        id: id ?? this.id,
      );
}
