import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:bird_matching_app/app/features/models/user.dart';

import '../../core/extensions/date_time_extensions.dart';
import 'order_item.dart';

class Order {
  final int id;
  final int userId;
  final int? markingId;
  final int? colorId;
  final int? assignedEmployeeId;
  final User? employee;
  final User? user;
  final Map<String, String?> statuses;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String orderTitle;
  final String statusTitle;
  final MarkingModel? marking;
  final ColorModel? color;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    this.markingId,
    this.colorId,
    this.assignedEmployeeId,
    this.employee,
    this.user,
    required this.statuses,
    required this.createdAt,
    required this.updatedAt,
    required this.orderTitle,
    required this.statusTitle,
    this.marking,
    this.color,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      userId: json['user_id'],
      markingId: json['marking_id'],
      colorId: json['color_id'],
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
      marking: json['marking'] != null ? MarkingModel.fromJson(json['marking']) : null,
      color: json['color'] != null ? ColorModel.fromJson(json['color']) : null,
      items: List<OrderItem>.from(json['items'].map((x) => OrderItem.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'marking_id': markingId,
        'color_id': colorId,
        'assigned_employee_id': assignedEmployeeId,
        'statuses': statuses,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'orderTitle': orderTitle,
        'statusTitle': statusTitle,
        'marking': marking?.toJson(),
        'color': color?.toJson(),
        'items': items.map((e) => e.toJson()).toList(),
      };
}
