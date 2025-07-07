import '../../../data/models/remote/response/notifications_response_dto.dart';
import '../notification.dart';

extension NotificationsResponseDtoExtensions on NotificationsResponseDto {
  Notification get toDomain => Notification(
        id: id,
        title: title,
        description: description,
        createdAt: createdAt,
        updatedAt: updatedAt,
        image: image,
      );
}

extension ListNotificationsResponseDtoExtensions on List<NotificationsResponseDto> {
  List<Notification> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
