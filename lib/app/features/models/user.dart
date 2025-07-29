
import '../@application/birds/birds/models/bird.dart';

class User {
  final int id;
  final String name;
  final String? email;
  final String? role;
  final int? markingId;
  final Marking? marking;
  final String? image;
  final String? token;
  final String? createdAt;
  final String? updatedAt;

  User({
    required this.id,
    this.name = '',
    this.email,
    this.role,
    this.markingId,
    this.marking,
    this.image,
    this.token,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'],
      role: json['admin'],
      markingId: json['marking_id'],
      marking: json['marking'] != null ? Marking.fromJson(json['marking']) : null,
      image: json['image'],
      token: json['token'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'admin': role,
      'marking_id': markingId,
      'marking': marking,
      'image': image,
      'token': token,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
