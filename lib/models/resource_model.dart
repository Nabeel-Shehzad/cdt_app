enum ResourceType {
  projector,
  smartboard,
  computer,
  camera,
  microphone,
  sensor,
  other,
}

enum ResourceStatus { available, inUse, maintenance, damaged }

class ResourceModel {
  final int? id;
  final String resourceName;
  final ResourceType type;
  final String? location;
  final ResourceStatus status;
  final String? serialNumber;
  final DateTime? lastMaintenance;
  final DateTime? nextMaintenance;
  final String? notes;
  final DateTime createdAt;

  ResourceModel({
    this.id,
    required this.resourceName,
    required this.type,
    this.location,
    this.status = ResourceStatus.available,
    this.serialNumber,
    this.lastMaintenance,
    this.nextMaintenance,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resourceName': resourceName,
      'type': type.toString().split('.').last,
      'location': location,
      'status': status.toString().split('.').last,
      'serialNumber': serialNumber,
      'lastMaintenance': lastMaintenance?.toIso8601String(),
      'nextMaintenance': nextMaintenance?.toIso8601String(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ResourceModel.fromMap(Map<String, dynamic> map) {
    return ResourceModel(
      id: map['id'],
      resourceName: map['resourceName'],
      type: ResourceType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
      ),
      location: map['location'],
      status: ResourceStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
      ),
      serialNumber: map['serialNumber'],
      lastMaintenance: map['lastMaintenance'] != null
          ? DateTime.parse(map['lastMaintenance'])
          : null,
      nextMaintenance: map['nextMaintenance'] != null
          ? DateTime.parse(map['nextMaintenance'])
          : null,
      notes: map['notes'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}

class ResourceBookingModel {
  final int? id;
  final int resourceId;
  final int userId;
  final int? courseId;
  final DateTime startTime;
  final DateTime endTime;
  final String? purpose;
  final bool isApproved;
  final DateTime createdAt;

  ResourceBookingModel({
    this.id,
    required this.resourceId,
    required this.userId,
    this.courseId,
    required this.startTime,
    required this.endTime,
    this.purpose,
    this.isApproved = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'resourceId': resourceId,
      'userId': userId,
      'courseId': courseId,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'purpose': purpose,
      'isApproved': isApproved ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ResourceBookingModel.fromMap(Map<String, dynamic> map) {
    return ResourceBookingModel(
      id: map['id'],
      resourceId: map['resourceId'],
      userId: map['userId'],
      courseId: map['courseId'],
      startTime: DateTime.parse(map['startTime']),
      endTime: DateTime.parse(map['endTime']),
      purpose: map['purpose'],
      isApproved: map['isApproved'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
