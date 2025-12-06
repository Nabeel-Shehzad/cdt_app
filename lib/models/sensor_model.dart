enum SensorType {
  temperature,
  humidity,
  co2,
  light,
  rfid,
  camera,
  motion,
  occupancy,
}

enum SensorStatus { active, inactive, maintenance, error }

class SensorModel {
  final int? id;
  final String sensorId;
  final String sensorName;
  final SensorType type;
  final String? classroom;
  final SensorStatus status;
  final String? location;
  final Map<String, dynamic>? configuration;
  final DateTime? lastCalibration;
  final DateTime? lastMaintenance;
  final String? firmwareVersion;
  final DateTime createdAt;

  SensorModel({
    this.id,
    required this.sensorId,
    required this.sensorName,
    required this.type,
    this.classroom,
    this.status = SensorStatus.active,
    this.location,
    this.configuration,
    this.lastCalibration,
    this.lastMaintenance,
    this.firmwareVersion,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sensorId': sensorId,
      'sensorName': sensorName,
      'type': type.toString().split('.').last,
      'classroom': classroom,
      'status': status.toString().split('.').last,
      'location': location,
      'configuration': configuration != null ? configuration.toString() : null,
      'lastCalibration': lastCalibration?.toIso8601String(),
      'lastMaintenance': lastMaintenance?.toIso8601String(),
      'firmwareVersion': firmwareVersion,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory SensorModel.fromMap(Map<String, dynamic> map) {
    return SensorModel(
      id: map['id'],
      sensorId: map['sensorId'],
      sensorName: map['sensorName'],
      type: SensorType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
      ),
      classroom: map['classroom'],
      status: SensorStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
      ),
      location: map['location'],
      configuration: map['configuration'],
      lastCalibration: map['lastCalibration'] != null
          ? DateTime.parse(map['lastCalibration'])
          : null,
      lastMaintenance: map['lastMaintenance'] != null
          ? DateTime.parse(map['lastMaintenance'])
          : null,
      firmwareVersion: map['firmwareVersion'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
