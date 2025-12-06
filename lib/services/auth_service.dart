import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../database/database_helper.dart';
import '../models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Hash password
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Register new user
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
    required UserRole role,
    String? department,
    String? contactNumber,
  }) async {
    try {
      // Check if user already exists
      final existingUser = await _dbHelper.getUserByEmail(email);
      if (existingUser != null) {
        return {
          'success': false,
          'message': 'User with this email already exists',
        };
      }

      // Hash password and create user
      final hashedPassword = _hashPassword(password);
      final user = UserModel(
        email: email.toLowerCase(),
        password: hashedPassword,
        name: name,
        role: role,
        department: department,
        contactNumber: contactNumber,
      );

      final userId = await _dbHelper.createUser(user);

      return {
        'success': true,
        'message': 'Registration successful',
        'userId': userId,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Registration failed: ${e.toString()}',
      };
    }
  }

  // Login user
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final user = await _dbHelper.getUserByEmail(email.toLowerCase());

      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      final hashedPassword = _hashPassword(password);
      if (user.password != hashedPassword) {
        return {'success': false, 'message': 'Incorrect password'};
      }

      // Update last login
      final updatedUser = user.copyWith(lastLogin: DateTime.now());
      await _dbHelper.updateUser(updatedUser);

      // Save session
      await _saveSession(updatedUser);

      return {
        'success': true,
        'message': 'Login successful',
        'user': updatedUser,
      };
    } catch (e) {
      return {'success': false, 'message': 'Login failed: ${e.toString()}'};
    }
  }

  // Save user session
  Future<void> _saveSession(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('userId', user.id!);
    await prefs.setString('userEmail', user.email);
    await prefs.setString('userName', user.name);
    await prefs.setString('userRole', user.role.toString().split('.').last);
    await prefs.setBool('isLoggedIn', true);
  }

  // Get current user from session
  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');

    if (userId == null) return null;

    return await _dbHelper.getUserById(userId);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  // Logout user
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Password recovery (simulated - sends email)
  Future<Map<String, dynamic>> requestPasswordReset(String email) async {
    try {
      final user = await _dbHelper.getUserByEmail(email.toLowerCase());

      if (user == null) {
        return {'success': false, 'message': 'No user found with this email'};
      }

      // In a real app, this would send an email
      // For demo purposes, we'll just simulate success
      return {
        'success': true,
        'message': 'Password reset instructions have been sent to your email',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Password reset failed: ${e.toString()}',
      };
    }
  }

  // Change password
  Future<Map<String, dynamic>> changePassword({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = await _dbHelper.getUserById(userId);

      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      final hashedCurrentPassword = _hashPassword(currentPassword);
      if (user.password != hashedCurrentPassword) {
        return {'success': false, 'message': 'Current password is incorrect'};
      }

      final hashedNewPassword = _hashPassword(newPassword);
      final updatedUser = user.copyWith(password: hashedNewPassword);
      await _dbHelper.updateUser(updatedUser);

      return {'success': true, 'message': 'Password changed successfully'};
    } catch (e) {
      return {
        'success': false,
        'message': 'Password change failed: ${e.toString()}',
      };
    }
  }

  // Update user profile
  Future<Map<String, dynamic>> updateProfile({
    required int userId,
    String? name,
    String? department,
    String? contactNumber,
    String? coursesTaught,
    String? preferredTeachingMethods,
    String? enrollmentDetails,
  }) async {
    try {
      final user = await _dbHelper.getUserById(userId);

      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      final updatedUser = user.copyWith(
        name: name ?? user.name,
        department: department ?? user.department,
        contactNumber: contactNumber ?? user.contactNumber,
        coursesTaught: coursesTaught ?? user.coursesTaught,
        preferredTeachingMethods:
            preferredTeachingMethods ?? user.preferredTeachingMethods,
        enrollmentDetails: enrollmentDetails ?? user.enrollmentDetails,
      );

      await _dbHelper.updateUser(updatedUser);

      return {
        'success': true,
        'message': 'Profile updated successfully',
        'user': updatedUser,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Profile update failed: ${e.toString()}',
      };
    }
  }
}
