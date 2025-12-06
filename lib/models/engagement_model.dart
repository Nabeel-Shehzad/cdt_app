class EngagementDataModel {
  final int? id;
  final int studentId;
  final int courseId;
  final DateTime sessionDate;
  final int participationCount; // Number of interactions
  final double attentionScore; // 0-100
  final double activityScore; // 0-100
  final double overallEngagementScore; // 0-100
  final int? questionAsked;
  final int? questionAnswered;
  final String? notes;
  final DateTime createdAt;

  EngagementDataModel({
    this.id,
    required this.studentId,
    required this.courseId,
    required this.sessionDate,
    this.participationCount = 0,
    this.attentionScore = 0.0,
    this.activityScore = 0.0,
    this.overallEngagementScore = 0.0,
    this.questionAsked,
    this.questionAnswered,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'courseId': courseId,
      'sessionDate': sessionDate.toIso8601String(),
      'participationCount': participationCount,
      'attentionScore': attentionScore,
      'activityScore': activityScore,
      'overallEngagementScore': overallEngagementScore,
      'questionAsked': questionAsked,
      'questionAnswered': questionAnswered,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory EngagementDataModel.fromMap(Map<String, dynamic> map) {
    return EngagementDataModel(
      id: map['id'],
      studentId: map['studentId'],
      courseId: map['courseId'],
      sessionDate: DateTime.parse(map['sessionDate']),
      participationCount: map['participationCount'] ?? 0,
      attentionScore: map['attentionScore']?.toDouble() ?? 0.0,
      activityScore: map['activityScore']?.toDouble() ?? 0.0,
      overallEngagementScore: map['overallEngagementScore']?.toDouble() ?? 0.0,
      questionAsked: map['questionAsked'],
      questionAnswered: map['questionAnswered'],
      notes: map['notes'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
