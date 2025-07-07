import 'branch.dart';

class User {
  final int id;
  final String name;
  final String? email;
  final String? role;
  final int? branchId;
  final Branch? branch;
  final String? image;
  final String? token;
  final String? createdAt;
  final String? updatedAt;

  User({
    required this.id,
    this.name = '',
    this.email,
    this.role,
    this.branchId,
    this.branch,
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
      branchId: json['branch_id'],
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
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
      'branch_id': branchId,
      'branch': branch,
      'image': image,
      'token': token,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
