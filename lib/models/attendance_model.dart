enum AttendanceStatus { present, absent, late, excused }

enum AttendanceMethod { rfid, biometric, facial, manual }

class AttendanceModel {
  final int? id;
  final int studentId;
  final int courseId;
  final DateTime date;
  final AttendanceStatus status;
  final AttendanceMethod method;
  final String? notes;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final bool isManuallyEdited;
  final int? editedBy; // User ID who edited
  final DateTime createdAt;

  AttendanceModel({
    this.id,
    required this.studentId,
    required this.courseId,
    required this.date,
    required this.status,
    required this.method,
    this.notes,
    this.checkInTime,
    this.checkOutTime,
    this.isManuallyEdited = false,
    this.editedBy,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'courseId': courseId,
      'date': date.toIso8601String(),
      'status': status.toString().split('.').last,
      'method': method.toString().split('.').last,
      'notes': notes,
      'checkInTime': checkInTime?.toIso8601String(),
      'checkOutTime': checkOutTime?.toIso8601String(),
      'isManuallyEdited': isManuallyEdited ? 1 : 0,
      'editedBy': editedBy,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: map['id'],
      studentId: map['studentId'],
      courseId: map['courseId'],
      date: DateTime.parse(map['date']),
      status: AttendanceStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
      ),
      method: AttendanceMethod.values.firstWhere(
        (e) => e.toString().split('.').last == map['method'],
      ),
      notes: map['notes'],
      checkInTime: map['checkInTime'] != null
          ? DateTime.parse(map['checkInTime'])
          : null,
      checkOutTime: map['checkOutTime'] != null
          ? DateTime.parse(map['checkOutTime'])
          : null,
      isManuallyEdited: map['isManuallyEdited'] == 1,
      editedBy: map['editedBy'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
