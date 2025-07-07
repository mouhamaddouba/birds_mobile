import 'package:bird_matching_app/app/core/extensions/date_time_extensions.dart';
import 'package:bird_matching_app/app/features/models/user.dart';

import 'branch.dart';
import 'repo.dart';

class TransferOrder {
  final int id;
  final String description;
  final String type;
  final Branch sourceBranch;
  final int userId;
  final int? branchId;
  final int? repoId;
  final int? assignedEmployeeId;
  final User? employee;
  final Map<String, String?> statuses;
  final String acceptance;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String orderTitle;
  final String statusTitle;
  final Branch? branch; // Can be null or a Branch object
  final Repo? repo; // Can be null or a Repo object

  TransferOrder({
    required this.id,
    required this.description,
    required this.type,
    required this.sourceBranch,
    required this.userId,
    required this.employee,
    this.branchId,
    this.repoId,
    required this.assignedEmployeeId,
    required this.statuses,
    required this.acceptance,
    required this.createdAt,
    required this.updatedAt,
    required this.orderTitle,
    required this.statusTitle,
    this.branch,
    this.repo,
  });

  TransferOrder.defaultObj()
      : this(
          id: 0,
          description: '',
          type: '',
          sourceBranch: Branch.defaultObj(),
          userId: 0,
          employee: null,
          branchId: null,
          repoId: null,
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
    Branch? sourceBranch,
    int? userId,
    int? branchId,
    bool clearBranchId = false,
    int? repoId,
    bool clearRepoId = false,
    int? assignedEmployeeId,
    User? employee,
    Map<String, String?>? statuses,
    String? acceptance,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? orderTitle,
    String? statusTitle,
    Branch? branch,
    Repo? repo,
  }) =>
      TransferOrder(
        id: id ?? this.id,
        description: description ?? this.description,
        type: type ?? this.type,
        sourceBranch: sourceBranch ?? this.sourceBranch,
        userId: userId ?? this.userId,
        employee: employee ?? this.employee,
        branchId: clearBranchId ? null : branchId ?? this.branchId,
        repoId: clearRepoId ? null : repoId ?? this.repoId,
        assignedEmployeeId: assignedEmployeeId ?? this.assignedEmployeeId,
        statuses: statuses ?? this.statuses,
        acceptance: acceptance ?? this.acceptance,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        orderTitle: orderTitle ?? this.orderTitle,
        statusTitle: statusTitle ?? this.statusTitle,
        branch: clearBranchId ? null : branch ?? this.branch,
        repo: clearRepoId ? null : repo ?? this.repo,
      );

  factory TransferOrder.fromJson(
    Map<String, dynamic> json,
  ) =>
      TransferOrder(
        id: json['id'],
        description: json['description'],
        type: json['type'],
        sourceBranch: Branch.fromJson(json['source_branch']),
        userId: json['user_id'],
        branchId: json['branch_id'],
        repoId: json['repo_id'],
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
        branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
        repo: json['repo'] != null ? Repo.fromJson(json['repo']) : null,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'type': type,
      'source_branch': sourceBranch.toJson(),
      'user_id': userId,
      'branch_id': branchId,
      'repo_id': repoId,
      'assigned_employee_id': assignedEmployeeId,
      'employee': employee,
      'statuses': statuses,
      'acceptance': acceptance,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'orderTitle': orderTitle,
      'statusTitle': statusTitle,
      'branch': branch?.toJson(),
      'repo': repo?.toJson(),
    };
  }
}
