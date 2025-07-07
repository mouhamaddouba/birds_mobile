import 'package:bird_matching_app/app/features/models/user.dart';

import '../../core/extensions/date_time_extensions.dart';
import 'branch.dart';
import 'order_item.dart';
import 'repo.dart';

class Order {
  final int id;
  final int userId;
  final int? branchId;
  final int? repoId;
  final int? assignedEmployeeId;
  final User? employee;
  final User? user;
  final Map<String, String?> statuses;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String orderTitle;
  final String statusTitle;
  final Branch? branch;
  final Repo? repo;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    this.branchId,
    this.repoId,
    this.assignedEmployeeId,
    this.employee,
    this.user,
    required this.statuses,
    required this.createdAt,
    required this.updatedAt,
    required this.orderTitle,
    required this.statusTitle,
    this.branch,
    this.repo,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      userId: json['user_id'],
      branchId: json['branch_id'],
      repoId: json['repo_id'],
      assignedEmployeeId: json['assigned_employee_id'],
      employee: json['employee'] != null ? User.fromJson(json['employee']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      statuses: Map<String, String?>.from(json['statuses'] ?? {}),
      createdAt: JiffyExtensions.parseOrNow(
        json['created_at'],
      ).dateTime,
      updatedAt: JiffyExtensions.parseOrNow(
        json['updated_at'],
      ).dateTime,
      orderTitle: json['orderTitle'],
      statusTitle: json['statusTitle'],
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      repo: json['repo'] != null ? Repo.fromJson(json['repo']) : null,
      items: List<OrderItem>.from(json['items'].map((x) => OrderItem.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'branch_id': branchId,
        'repo_id': repoId,
        'assigned_employee_id': assignedEmployeeId,
        'statuses': statuses,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'orderTitle': orderTitle,
        'statusTitle': statusTitle,
        'branch': branch?.toJson(),
        'repo': repo?.toJson(),
        'items': items.map((e) => e.toJson()).toList(),
      };
}
