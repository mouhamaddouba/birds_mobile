import '../../../../../../../core/extensions/date_time_extensions.dart';

class NotificationsResponseDto {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? image;

  NotificationsResponseDto({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
  });

  factory NotificationsResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      NotificationsResponseDto(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        createdAt: JiffyExtensions.parseOrNow(
          json['created_at'],
        ).dateTime,
        updatedAt: JiffyExtensions.parseOrNow(
          json['updated_at'],
        ).dateTime,
        image: json['image'],
      );
}
