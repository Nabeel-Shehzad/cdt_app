import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/course_model.dart';
import '../models/user_model.dart';

class CourseProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<CourseModel> _courses = [];
  List<CourseModel> _myCourses = [];
  List<UserModel> _courseStudents = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<CourseModel> get courses => _courses;
  List<CourseModel> get myCourses => _myCourses;
  List<UserModel> get courseStudents => _courseStudents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadAllCourses() async {
    _isLoading = true;
    notifyListeners();

    try {
      _courses = await _dbHelper.getAllCourses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadInstructorCourses(int instructorId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _myCourses = await _dbHelper.getCoursesByInstructor(instructorId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadStudentCourses(int studentId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _myCourses = await _dbHelper.getStudentCourses(studentId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCourseStudents(int courseId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _courseStudents = await _dbHelper.getCourseStudents(courseId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createCourse(CourseModel course) async {
    try {
      await _dbHelper.createCourse(course);
      await loadAllCourses();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCourse(CourseModel course) async {
    try {
      await _dbHelper.updateCourse(course);
      await loadAllCourses();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<CourseModel?> getCourseById(int courseId) async {
    try {
      return await _dbHelper.getCourseById(courseId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
