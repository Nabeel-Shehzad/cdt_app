import 'dart:math';
import '../models/environmental_data_model.dart';
import '../models/sensor_model.dart';

class DummyIoTService {
  final Random _random = Random();

  // Generate realistic temperature data (18-28°C)
  double generateTemperature() {
    return 18 + _random.nextDouble() * 10;
  }

  // Generate realistic humidity data (30-70%)
  double generateHumidity() {
    return 30 + _random.nextDouble() * 40;
  }

  // Generate realistic CO2 levels (400-1500 PPM)
  double generateCO2Level() {
    return 400 + _random.nextDouble() * 1100;
  }

  // Generate realistic light levels (200-600 Lux)
  double generateLightLevel() {
    return 200 + _random.nextDouble() * 400;
  }

  // Generate environmental data for a specific sensor
  EnvironmentalDataModel generateEnvironmentalData({
    required int sensorId,
    required String classroom,
  }) {
    final temp = generateTemperature();
    final humidity = generateHumidity();
    final co2 = generateCO2Level();
    final light = generateLightLevel();

    final data = EnvironmentalDataModel(
      sensorId: sensorId,
      classroom: classroom,
      temperature: temp,
      humidity: humidity,
      co2Level: co2,
      lightLevel: light,
      timestamp: DateTime.now(),
    );

    // Check if alert is needed
    return EnvironmentalDataModel(
      sensorId: sensorId,
      classroom: classroom,
      temperature: temp,
      humidity: humidity,
      co2Level: co2,
      lightLevel: light,
      timestamp: DateTime.now(),
      isAlert: data.checkThresholds(),
    );
  }

  // Generate batch environmental data for historical trends
  List<EnvironmentalDataModel> generateHistoricalData({
    required int sensorId,
    required String classroom,
    required DateTime startDate,
    required DateTime endDate,
    int intervalsPerDay = 24, // One reading per hour by default
  }) {
    final List<EnvironmentalDataModel> dataList = [];
    final duration = endDate.difference(startDate);
    final totalIntervals = duration.inDays * intervalsPerDay;
    final intervalDuration = Duration(
      minutes: (duration.inMinutes / totalIntervals).round(),
    );

    DateTime currentTime = startDate;
    for (int i = 0; i < totalIntervals; i++) {
      final temp = generateTemperature();
      final humidity = generateHumidity();
      final co2 = generateCO2Level();
      final light = generateLightLevel();

      final data = EnvironmentalDataModel(
        sensorId: sensorId,
        classroom: classroom,
        temperature: temp,
        humidity: humidity,
        co2Level: co2,
        lightLevel: light,
        timestamp: currentTime,
      );

      dataList.add(
        EnvironmentalDataModel(
          sensorId: sensorId,
          classroom: classroom,
          temperature: temp,
          humidity: humidity,
          co2Level: co2,
          lightLevel: light,
          timestamp: currentTime,
          isAlert: data.checkThresholds(),
        ),
      );

      currentTime = currentTime.add(intervalDuration);
    }

    return dataList;
  }

  // Simulate RFID attendance detection
  bool simulateRFIDDetection() {
    // 95% success rate for RFID detection
    return _random.nextDouble() < 0.95;
  }

  // Simulate facial recognition attendance
  bool simulateFacialRecognition() {
    // 90% success rate for facial recognition
    return _random.nextDouble() < 0.90;
  }

  // Simulate biometric attendance
  bool simulateBiometricDetection() {
    // 98% success rate for biometric
    return _random.nextDouble() < 0.98;
  }

  // Generate engagement score (0-100)
  double generateEngagementScore() {
    // Generate a score with some realistic distribution
    // Most students will score between 60-90
    final baseScore = 60 + _random.nextDouble() * 30;
    // Add some random variation
    final variation = (_random.nextDouble() - 0.5) * 20;
    final score = (baseScore + variation).clamp(0.0, 100.0);
    return double.parse(score.toStringAsFixed(2));
  }

  // Generate attention score based on time of day and duration
  double generateAttentionScore(DateTime sessionTime, int minutesElapsed) {
    // Attention typically decreases over time and varies by time of day
    double baseScore = 80.0;

    // Reduce attention as time progresses
    final attentionDecay = (minutesElapsed / 60) * 10; // Decrease per hour
    baseScore -= attentionDecay;

    // Time of day factor
    final hour = sessionTime.hour;
    if (hour < 9 || hour > 16) {
      // Early morning or late afternoon - lower attention
      baseScore -= 10;
    } else if (hour >= 10 && hour <= 12) {
      // Mid-morning - peak attention
      baseScore += 5;
    }

    // Add random variation
    final variation = (_random.nextDouble() - 0.5) * 15;
    final score = (baseScore + variation).clamp(0.0, 100.0);
    return double.parse(score.toStringAsFixed(2));
  }

  // Generate activity score
  double generateActivityScore() {
    final baseScore = 50 + _random.nextDouble() * 40;
    final variation = (_random.nextDouble() - 0.5) * 20;
    final score = (baseScore + variation).clamp(0.0, 100.0);
    return double.parse(score.toStringAsFixed(2));
  }

  // Generate participation count
  int generateParticipationCount() {
    // Most students participate 0-5 times per session
    return _random.nextInt(6);
  }

  // Generate sensor health status
  SensorStatus generateSensorStatus() {
    final rand = _random.nextDouble();
    if (rand < 0.85) return SensorStatus.active;
    if (rand < 0.92) return SensorStatus.inactive;
    if (rand < 0.97) return SensorStatus.maintenance;
    return SensorStatus.error;
  }

  // Simulate occupancy count for a classroom
  int generateOccupancyCount(int maxCapacity) {
    // Generate realistic occupancy (usually 60-90% of capacity)
    final minOccupancy = (maxCapacity * 0.6).round();
    final maxOccupancy = (maxCapacity * 0.95).round();
    return minOccupancy + _random.nextInt(maxOccupancy - minOccupancy + 1);
  }

  // Generate realistic timestamps for attendance
  DateTime generateCheckInTime(DateTime classStartTime) {
    // Students arrive within 10 minutes before or after class start
    final minutesVariation = _random.nextInt(21) - 10; // -10 to +10 minutes
    return classStartTime.add(Duration(minutes: minutesVariation));
  }

  DateTime generateCheckOutTime(DateTime classEndTime) {
    // Students leave within 5 minutes of class end
    final minutesVariation = _random.nextInt(11) - 2; // -2 to +8 minutes
    return classEndTime.add(Duration(minutes: minutesVariation));
  }
}
