class Notification {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? image;

  Notification({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
  });

  factory Notification.defaultObj() => Notification(
        id: 0,
        title: '',
        description: '',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        image: null,
      );

  Notification copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? image,
  }) =>
      Notification(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        image: image ?? this.image,
      );
}
