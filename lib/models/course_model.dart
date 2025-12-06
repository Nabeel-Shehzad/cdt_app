class CourseModel {
  final int? id;
  final String courseCode;
  final String courseName;
  final String department;
  final int instructorId;
  final String schedule;
  final String? classroom;
  final int maxCapacity;
  final DateTime createdAt;

  CourseModel({
    this.id,
    required this.courseCode,
    required this.courseName,
    required this.department,
    required this.instructorId,
    required this.schedule,
    this.classroom,
    required this.maxCapacity,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'courseCode': courseCode,
      'courseName': courseName,
      'department': department,
      'instructorId': instructorId,
      'schedule': schedule,
      'classroom': classroom,
      'maxCapacity': maxCapacity,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      id: map['id'],
      courseCode: map['courseCode'],
      courseName: map['courseName'],
      department: map['department'],
      instructorId: map['instructorId'],
      schedule: map['schedule'],
      classroom: map['classroom'],
      maxCapacity: map['maxCapacity'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
