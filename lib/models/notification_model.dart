enum NotificationType {
  alert,
  reminder,
  update,
  warning,
  info,
  attendance,
  engagement,
  environmental,
  equipment,
}

class NotificationModel {
  final int? id;
  final int userId;
  final NotificationType type;
  final String title;
  final String message;
  final bool isRead;
  final DateTime createdAt;
  final String? actionLink;
  final Map<String, dynamic>? metadata;

  NotificationModel({
    this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    this.isRead = false,
    DateTime? createdAt,
    this.actionLink,
    this.metadata,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type.toString().split('.').last,
      'title': title,
      'message': message,
      'isRead': isRead ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'actionLink': actionLink,
      'metadata': metadata?.toString(),
    };
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'],
      userId: map['userId'],
      type: NotificationType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
      ),
      title: map['title'],
      message: map['message'],
      isRead: map['isRead'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      actionLink: map['actionLink'],
      metadata: map['metadata'],
    );
  }

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      userId: userId,
      type: type,
      title: title,
      message: message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
      actionLink: actionLink,
      metadata: metadata,
    );
  }
}
