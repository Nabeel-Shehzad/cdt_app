import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/attendance_model.dart';
import '../models/user_model.dart';
import '../services/dummy_iot_service.dart';

class AttendanceProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final DummyIoTService _iotService = DummyIoTService();

  List<AttendanceModel> _attendanceRecords = [];
  Map<int, AttendanceModel> _todayAttendance = {};
  bool _isLoading = false;
  String? _errorMessage;

  List<AttendanceModel> get attendanceRecords => _attendanceRecords;
  Map<int, AttendanceModel> get todayAttendance => _todayAttendance;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadCourseAttendance(int courseId, DateTime date) async {
    _isLoading = true;
    notifyListeners();

    try {
      _attendanceRecords = await _dbHelper.getAttendanceByCourse(
        courseId,
        date,
      );
      _todayAttendance = {
        for (var record in _attendanceRecords) record.studentId: record,
      };
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadStudentAttendance(int studentId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _attendanceRecords = await _dbHelper.getAttendanceByStudent(studentId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> markAttendance(AttendanceModel attendance) async {
    try {
      await _dbHelper.createAttendance(attendance);
      _todayAttendance[attendance.studentId] = attendance;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateAttendance(AttendanceModel attendance) async {
    try {
      await _dbHelper.updateAttendance(attendance);
      _todayAttendance[attendance.studentId] = attendance;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> autoMarkAttendanceWithRFID(
    int courseId,
    List<UserModel> students,
    DateTime classStartTime,
  ) async {
    try {
      for (var student in students) {
        final detected = _iotService.simulateRFIDDetection();

        if (detected) {
          final checkInTime = _iotService.generateCheckInTime(classStartTime);
          final isLate = checkInTime.isAfter(classStartTime);

          final attendance = AttendanceModel(
            studentId: student.id!,
            courseId: courseId,
            date: DateTime.now(),
            status: isLate ? AttendanceStatus.late : AttendanceStatus.present,
            method: AttendanceMethod.rfid,
            checkInTime: checkInTime,
            notes: detected ? 'Auto-detected by RFID' : null,
          );

          await markAttendance(attendance);
        } else {
          // Mark as absent if not detected
          final attendance = AttendanceModel(
            studentId: student.id!,
            courseId: courseId,
            date: DateTime.now(),
            status: AttendanceStatus.absent,
            method: AttendanceMethod.rfid,
            notes: 'Not detected by RFID',
          );

          await markAttendance(attendance);
        }
      }

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  double getAttendancePercentage(int studentId) {
    final studentRecords = _attendanceRecords
        .where((record) => record.studentId == studentId)
        .toList();

    if (studentRecords.isEmpty) return 0.0;

    final presentCount = studentRecords
        .where(
          (record) =>
              record.status == AttendanceStatus.present ||
              record.status == AttendanceStatus.late,
        )
        .length;

    return (presentCount / studentRecords.length) * 100;
  }

  Map<AttendanceStatus, int> getAttendanceStats(int courseId) {
    final courseRecords = _attendanceRecords
        .where((r) => r.courseId == courseId)
        .toList();

    return {
      AttendanceStatus.present: courseRecords
          .where((r) => r.status == AttendanceStatus.present)
          .length,
      AttendanceStatus.absent: courseRecords
          .where((r) => r.status == AttendanceStatus.absent)
          .length,
      AttendanceStatus.late: courseRecords
          .where((r) => r.status == AttendanceStatus.late)
          .length,
      AttendanceStatus.excused: courseRecords
          .where((r) => r.status == AttendanceStatus.excused)
          .length,
    };
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
