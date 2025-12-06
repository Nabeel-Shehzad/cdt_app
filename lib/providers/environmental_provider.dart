import 'dart:async';
import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/environmental_data_model.dart';
import '../models/sensor_model.dart';
import '../services/dummy_iot_service.dart';

class EnvironmentalProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final DummyIoTService _iotService = DummyIoTService();

  Map<String, EnvironmentalDataModel?> _currentData = {};
  Map<String, List<EnvironmentalDataModel>> _historicalData = {};
  List<SensorModel> _sensors = [];
  bool _isLoading = false;
  String? _errorMessage;
  Timer? _realTimeUpdateTimer;

  Map<String, EnvironmentalDataModel?> get currentData => _currentData;
  Map<String, List<EnvironmentalDataModel>> get historicalData =>
      _historicalData;
  List<SensorModel> get sensors => _sensors;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  EnvironmentalProvider() {
    _startRealTimeUpdates();
  }

  void _startRealTimeUpdates() {
    // Update data every 5 seconds to simulate real-time IoT
    _realTimeUpdateTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _updateRealTimeData(),
    );
  }

  Future<void> _updateRealTimeData() async {
    try {
      final classrooms = [
        'Room 101',
        'Room 102',
        'Room 201',
        'Room 202',
        'Room 301',
        'Room 302',
      ];

      for (var classroom in classrooms) {
        final sensors = await _dbHelper.getSensorsByClassroom(classroom);
        if (sensors.isNotEmpty) {
          final envSensor = sensors.firstWhere(
            (s) => s.type == SensorType.temperature,
            orElse: () => sensors.first,
          );

          final data = _iotService.generateEnvironmentalData(
            sensorId: envSensor.id!,
            classroom: classroom,
          );

          await _dbHelper.createEnvironmentalData(data);
          _currentData[classroom] = data;

          // Create alert notification if thresholds exceeded
          if (data.isAlert) {
            // TODO: Create notification
          }
        }
      }

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
    }
  }

  Future<void> loadSensors() async {
    _isLoading = true;
    notifyListeners();

    try {
      _sensors = await _dbHelper.getAllSensors();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCurrentData(String classroom) async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentData[classroom] = await _dbHelper.getLatestEnvironmentalData(
        classroom,
      );
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadHistoricalData(
    String classroom,
    DateTime startDate,
    DateTime endDate,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      _historicalData[classroom] = await _dbHelper.getEnvironmentalData(
        classroom,
        startDate,
        endDate,
      );
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> generateHistoricalData(
    String classroom,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final sensors = await _dbHelper.getSensorsByClassroom(classroom);
      if (sensors.isEmpty) return;

      final envSensor = sensors.firstWhere(
        (s) => s.type == SensorType.temperature,
        orElse: () => sensors.first,
      );

      final dataList = _iotService.generateHistoricalData(
        sensorId: envSensor.id!,
        classroom: classroom,
        startDate: startDate,
        endDate: endDate,
        intervalsPerDay: 24,
      );

      for (var data in dataList) {
        await _dbHelper.createEnvironmentalData(data);
      }

      await loadHistoricalData(classroom, startDate, endDate);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<bool> createSensor(SensorModel sensor) async {
    try {
      await _dbHelper.createSensor(sensor);
      await loadSensors();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateSensor(SensorModel sensor) async {
    try {
      await _dbHelper.updateSensor(sensor);
      await loadSensors();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  List<SensorModel> getSensorsByClassroom(String classroom) {
    return _sensors.where((s) => s.classroom == classroom).toList();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _realTimeUpdateTimer?.cancel();
    super.dispose();
  }
}
