import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/notification_model.dart';

class NotificationProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<NotificationModel> _notifications = [];
  List<NotificationModel> _unreadNotifications = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<NotificationModel> get notifications => _notifications;
  List<NotificationModel> get unreadNotifications => _unreadNotifications;
  int get unreadCount => _unreadNotifications.length;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadNotifications(int userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _notifications = await _dbHelper.getUserNotifications(userId);
      _unreadNotifications = await _dbHelper.getUnreadNotifications(userId);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createNotification(NotificationModel notification) async {
    try {
      await _dbHelper.createNotification(notification);
      await loadNotifications(notification.userId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> markAsRead(int notificationId, int userId) async {
    try {
      await _dbHelper.markNotificationAsRead(notificationId);
      await loadNotifications(userId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> markAllAsRead(int userId) async {
    try {
      for (var notification in _unreadNotifications) {
        await _dbHelper.markNotificationAsRead(notification.id!);
      }
      await loadNotifications(userId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Helper methods to create specific notification types
  Future<void> sendAttendanceAlert(
    int userId,
    String studentName,
    String courseName,
  ) async {
    final notification = NotificationModel(
      userId: userId,
      type: NotificationType.attendance,
      title: 'Attendance Alert',
      message: '$studentName has low attendance in $courseName',
    );
    await createNotification(notification);
  }

  Future<void> sendEnvironmentalAlert(
    int userId,
    String classroom,
    String issue,
  ) async {
    final notification = NotificationModel(
      userId: userId,
      type: NotificationType.environmental,
      title: 'Environmental Alert',
      message: 'Alert in $classroom: $issue',
    );
    await createNotification(notification);
  }

  Future<void> sendEngagementAlert(int userId, String studentName) async {
    final notification = NotificationModel(
      userId: userId,
      type: NotificationType.engagement,
      title: 'Low Engagement Alert',
      message: '$studentName shows low engagement levels',
    );
    await createNotification(notification);
  }

  Future<void> sendEquipmentAlert(
    int userId,
    String resourceName,
    String issue,
  ) async {
    final notification = NotificationModel(
      userId: userId,
      type: NotificationType.equipment,
      title: 'Equipment Alert',
      message: '$resourceName: $issue',
    );
    await createNotification(notification);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
