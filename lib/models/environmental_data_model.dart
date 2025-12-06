class EnvironmentalDataModel {
  final int? id;
  final int sensorId;
  final String? classroom;
  final double? temperature; // Celsius
  final double? humidity; // Percentage
  final double? co2Level; // PPM
  final double? lightLevel; // Lux
  final DateTime timestamp;
  final bool isAlert; // True if exceeds thresholds

  EnvironmentalDataModel({
    this.id,
    required this.sensorId,
    this.classroom,
    this.temperature,
    this.humidity,
    this.co2Level,
    this.lightLevel,
    DateTime? timestamp,
    this.isAlert = false,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sensorId': sensorId,
      'classroom': classroom,
      'temperature': temperature,
      'humidity': humidity,
      'co2Level': co2Level,
      'lightLevel': lightLevel,
      'timestamp': timestamp.toIso8601String(),
      'isAlert': isAlert ? 1 : 0,
    };
  }

  factory EnvironmentalDataModel.fromMap(Map<String, dynamic> map) {
    return EnvironmentalDataModel(
      id: map['id'],
      sensorId: map['sensorId'],
      classroom: map['classroom'],
      temperature: map['temperature'],
      humidity: map['humidity'],
      co2Level: map['co2Level'],
      lightLevel: map['lightLevel'],
      timestamp: DateTime.parse(map['timestamp']),
      isAlert: map['isAlert'] == 1,
    );
  }

  // Check if any value exceeds optimal thresholds
  bool checkThresholds() {
    bool alert = false;
    if (temperature != null && (temperature! < 18 || temperature! > 24)) {
      alert = true;
    }
    if (humidity != null && (humidity! < 30 || humidity! > 60)) {
      alert = true;
    }
    if (co2Level != null && co2Level! > 1000) {
      alert = true;
    }
    if (lightLevel != null && (lightLevel! < 300 || lightLevel! > 500)) {
      alert = true;
    }
    return alert;
  }
}
