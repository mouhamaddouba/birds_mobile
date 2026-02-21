import '../../../diseases/models/disease.dart';
import '../../../preventions/models/prevention.dart';
import '../../../vaccines/presentaion/model/vaccine.dart';

/// Lightweight bird summary used within dosage task sub-tasks.
class DosageTaskBirdSummary {
  final int id;
  final String? ringNumber;
  final int? hatchYear;
  final bool isFoster;
  final int? cageNumber;

  DosageTaskBirdSummary({
    required this.id,
    required this.ringNumber,
    required this.hatchYear,
    required this.isFoster,
    required this.cageNumber,
  });

  factory DosageTaskBirdSummary.fromJson(Map<String, dynamic> json) {
    return DosageTaskBirdSummary(
      id: json['id'] is int ? json['id'] : (int.tryParse('${json['id']}') ?? 0),
      ringNumber: json['ring_number'] as String?,
      hatchYear: json['hatch_year'] as int?,
      isFoster: json['is_foster'] ?? false,
      cageNumber: json['cage_number'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ring_number': ringNumber,
      'hatch_year': hatchYear,
      'is_foster': isFoster,
      'cage_number': cageNumber,
    };
  }
}

/// Minimal record reference used in sub-tasks (disease_record / vaccination_record / prevention_record).
class DosageTaskBirdRecord {
  final int id;
  final DosageTaskBirdSummary? bird;

  DosageTaskBirdRecord({
    required this.id,
    required this.bird,
  });

  factory DosageTaskBirdRecord.fromJson(Map<String, dynamic> json) {
    return DosageTaskBirdRecord(
      id: json['id'] is int ? json['id'] : (int.tryParse('${json['id']}') ?? 0),
      bird: json['bird'] != null ? DosageTaskBirdSummary.fromJson(json['bird']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird': bird?.toJson(),
    };
  }
}

/// Each sub-task within a dosage task (one per bird).
class DosageTaskBird {
  final int id;
  final String status;
  final DosageTaskBirdRecord? diseaseRecord;
  final DosageTaskBirdRecord? vaccinationRecord;
  final DosageTaskBirdRecord? preventionRecord;

  DosageTaskBird({
    required this.id,
    required this.status,
    required this.diseaseRecord,
    required this.vaccinationRecord,
    required this.preventionRecord,
  });

  factory DosageTaskBird.fromJson(Map<String, dynamic> json) {
    return DosageTaskBird(
      id: json['id'] is int ? json['id'] : (int.tryParse('${json['id']}') ?? 0),
      status: json['status'] as String? ?? '',
      diseaseRecord: json['disease_record'] != null ? DosageTaskBirdRecord.fromJson(json['disease_record']) : null,
      vaccinationRecord: json['vaccination_record'] != null ? DosageTaskBirdRecord.fromJson(json['vaccination_record']) : null,
      preventionRecord: json['prevention_record'] != null ? DosageTaskBirdRecord.fromJson(json['prevention_record']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'disease_record': diseaseRecord?.toJson(),
      'vaccination_record': vaccinationRecord?.toJson(),
      'prevention_record': preventionRecord?.toJson(),
    };
  }
}

/// Main dosage task model.
class DosageTask {
  final int id;
  final String? title;
  final String? description;
  final DateTime? dueDate;
  final String status;
  final int birdsCount;
  final List<DosageTaskBird> tasks;
  final Disease? diseaseRecord;
  final Vaccine? vaccinationRecord;
  final Prevention? preventionRecord;
  final DateTime? completedAt;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  DosageTask({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    required this.birdsCount,
    required this.tasks,
    required this.diseaseRecord,
    required this.vaccinationRecord,
    required this.preventionRecord,
    this.completedAt,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  factory DosageTask.fromJson(Map<String, dynamic> json) {
    return DosageTask(
      id: json['id'] is int ? json['id'] : (int.tryParse('${json['id']}') ?? 0),
      title: json['title'] as String?,
      description: json['description'] as String?,
      dueDate: json['due_date'] != null ? DateTime.tryParse(json['due_date']) : null,
      status: json['status'] as String? ?? '',
      birdsCount: json['birds_count'] as int? ?? 0,
      tasks: (json['tasks'] as List?)
              ?.map(
                (e) => DosageTaskBird.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
      diseaseRecord: json['diseaseRecord'] != null || json['disease_record'] != null
          ? Disease.fromJson(
              (json['diseaseRecord'] ?? json['disease_record']) as Map<String, dynamic>,
            )
          : null,
      vaccinationRecord: json['vaccinationRecord'] != null || json['vaccination_record'] != null
          ? Vaccine.fromJson(
              (json['vaccinationRecord'] ?? json['vaccination_record']) as Map<String, dynamic>,
            )
          : null,
      preventionRecord: json['preventionRecord'] != null || json['prevention_record'] != null
          ? Prevention.fromJson(
              (json['preventionRecord'] ?? json['prevention_record']) as Map<String, dynamic>,
            )
          : null,
      completedAt: json['completed_at'] != null ? DateTime.tryParse(json['completed_at']) : null,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.tryParse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'due_date': dueDate?.toIso8601String(),
      'status': status,
      'birds_count': birdsCount,
      'tasks': tasks.map((e) => e.toJson()).toList(),
      'diseaseRecord': diseaseRecord?.toJson(),
      'vaccinationRecord': vaccinationRecord?.toJson(),
      'preventionRecord': preventionRecord?.toJson(),
      'completed_at': completedAt?.toIso8601String(),
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  DosageTask copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? dueDate,
    bool clearDueDate = false,
    String? status,
    int? birdsCount,
    List<DosageTaskBird>? tasks,
    Disease? diseaseRecord,
    bool clearDiseaseRecord = false,
    Vaccine? vaccinationRecord,
    bool clearVaccinationRecord = false,
    Prevention? preventionRecord,
    bool clearPreventionRecord = false,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DosageTask(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: clearDueDate ? null : dueDate ?? this.dueDate,
      status: status ?? this.status,
      birdsCount: birdsCount ?? this.birdsCount,
      tasks: tasks ?? this.tasks,
      diseaseRecord: clearDiseaseRecord ? null : diseaseRecord ?? this.diseaseRecord,
      vaccinationRecord: clearVaccinationRecord ? null : vaccinationRecord ?? this.vaccinationRecord,
      preventionRecord: clearPreventionRecord ? null : preventionRecord ?? this.preventionRecord,
      completedAt: clearCompletedAt ? null : completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static DosageTask defaultObj() {
    return DosageTask(
      id: 0,
      title: null,
      description: null,
      dueDate: null,
      status: '',
      birdsCount: 0,
      tasks: [],
      diseaseRecord: null,
      vaccinationRecord: null,
      preventionRecord: null,
      completedAt: null,
      notes: null,
      createdAt: null,
      updatedAt: null,
    );
  }

  /// Returns the record type label key (disease / vaccination / prevention).
  String get recordType {
    if (diseaseRecord != null) return 'disease';
    if (vaccinationRecord != null) return 'vaccination';
    if (preventionRecord != null) return 'prevention';
    return '';
  }
}

/// Statistics for dosage tasks.
class DosageTaskStats {
  final int total;
  final int pending;
  final int completed;
  final int overdue;
  final int skipped;

  DosageTaskStats({
    required this.total,
    required this.pending,
    required this.completed,
    required this.overdue,
    required this.skipped,
  });

  factory DosageTaskStats.fromJson(Map<String, dynamic> json) {
    return DosageTaskStats(
      total: json['total'] as int? ?? 0,
      pending: json['pending'] as int? ?? 0,
      completed: json['completed'] as int? ?? 0,
      overdue: json['overdue'] as int? ?? 0,
      skipped: json['skipped'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'pending': pending,
      'completed': completed,
      'overdue': overdue,
      'skipped': skipped,
    };
  }

  static DosageTaskStats defaultObj() {
    return DosageTaskStats(
      total: 0,
      pending: 0,
      completed: 0,
      overdue: 0,
      skipped: 0,
    );
  }
}
