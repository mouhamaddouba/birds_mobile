import 'package:bird_matching_app/app/core/extensions/date_time_extensions.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:bird_matching_app/app/features/models/user.dart';

class TransferOrder {
  final int id;
  final String description;
  final String type;
  final MarkingModel sourceMarking;
  final int userId;
  final int? markingId;
  final int? colorId;
  final int? assignedEmployeeId;
  final User? employee;
  final Map<String, String?> statuses;
  final String acceptance;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String orderTitle;
  final String statusTitle;
  final MarkingModel? marking; // Can be null or a Branch object
  final ColorModel? color; // Can be null or a Repo object

  TransferOrder({
    required this.id,
    required this.description,
    required this.type,
    required this.sourceMarking,
    required this.userId,
    required this.employee,
    this.markingId,
    this.colorId,
    required this.assignedEmployeeId,
    required this.statuses,
    required this.acceptance,
    required this.createdAt,
    required this.updatedAt,
    required this.orderTitle,
    required this.statusTitle,
    this.marking,
    this.color,
  });

  TransferOrder.defaultObj()
      : this(
          id: 0,
          description: '',
          type: '',
          sourceMarking: MarkingModel.defaultObj(),
          userId: 0,
          employee: null,
          markingId: null,
          colorId: null,
          assignedEmployeeId: 0,
          statuses: {},
          acceptance: '',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          orderTitle: '',
          statusTitle: '',
        );

  TransferOrder copyWith({
    int? id,
    String? description,
    String? type,
    MarkingModel? sourceMarking,
    int? userId,
    int? markingId,
    bool clearMarkingId = false,
    int? colorId,
    bool clearColorId = false,
    int? assignedEmployeeId,
    User? employee,
    Map<String, String?>? statuses,
    String? acceptance,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? orderTitle,
    String? statusTitle,
    MarkingModel? marking,
    ColorModel? color,
  }) =>
      TransferOrder(
        id: id ?? this.id,
        description: description ?? this.description,
        type: type ?? this.type,
        sourceMarking: sourceMarking ?? this.sourceMarking,
        userId: userId ?? this.userId,
        employee: employee ?? this.employee,
        markingId: clearMarkingId ? null : markingId ?? this.markingId,
        colorId: clearColorId ? null : colorId ?? this.colorId,
        assignedEmployeeId: assignedEmployeeId ?? this.assignedEmployeeId,
        statuses: statuses ?? this.statuses,
        acceptance: acceptance ?? this.acceptance,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        orderTitle: orderTitle ?? this.orderTitle,
        statusTitle: statusTitle ?? this.statusTitle,
        marking: clearMarkingId ? null : marking ?? this.marking,
        color: clearColorId ? null : color ?? this.color,
      );

  factory TransferOrder.fromJson(
    Map<String, dynamic> json,
  ) =>
      TransferOrder(
        id: json['id'],
        description: json['description'],
        type: json['type'],
        sourceMarking: MarkingModel.fromJson(json['source_marking']),
        userId: json['user_id'],
        markingId: json['marking_id'],
        colorId: json['color_id'],
        assignedEmployeeId: json['assigned_employee_id'],
        employee: json['employee'] != null ? User.fromJson(json['employee']) : null,
        statuses: Map<String, String?>.from(json['statuses'] ?? {}),
        acceptance: json['acceptance'],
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
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'type': type,
      'source_marking': sourceMarking.toJson(),
      'user_id': userId,
      'marking_id': markingId,
      'color_id': colorId,
      'assigned_employee_id': assignedEmployeeId,
      'employee': employee,
      'statuses': statuses,
      'acceptance': acceptance,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'orderTitle': orderTitle,
      'statusTitle': statusTitle,
      'marking': marking?.toJson(),
      'color': color?.toJson(),
    };
  }
}
