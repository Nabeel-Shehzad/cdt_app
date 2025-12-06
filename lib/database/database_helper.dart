import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/attendance_model.dart';
import '../models/sensor_model.dart';
import '../models/environmental_data_model.dart';
import '../models/engagement_model.dart';
import '../models/notification_model.dart';
import '../models/resource_model.dart';
import '../models/report_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cdt_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const realType = 'REAL';
    const textTypeNullable = 'TEXT';
    const intTypeNullable = 'INTEGER';

    // Users table
    await db.execute('''
      CREATE TABLE users (
        id $idType,
        email $textType UNIQUE,
        password $textType,
        name $textType,
        role $textType,
        department $textTypeNullable,
        contactNumber $textTypeNullable,
        coursesTaught $textTypeNullable,
        preferredTeachingMethods $textTypeNullable,
        enrollmentDetails $textTypeNullable,
        createdAt $textType,
        lastLogin $textTypeNullable
      )
    ''');

    // Courses table
    await db.execute('''
      CREATE TABLE courses (
        id $idType,
        courseCode $textType UNIQUE,
        courseName $textType,
        department $textType,
        instructorId $intType,
        schedule $textType,
        classroom $textTypeNullable,
        maxCapacity $intType,
        createdAt $textType,
        FOREIGN KEY (instructorId) REFERENCES users(id)
      )
    ''');

    // Attendance table
    await db.execute('''
      CREATE TABLE attendance (
        id $idType,
        studentId $intType,
        courseId $intType,
        date $textType,
        status $textType,
        method $textType,
        notes $textTypeNullable,
        checkInTime $textTypeNullable,
        checkOutTime $textTypeNullable,
        isManuallyEdited $intType DEFAULT 0,
        editedBy $intTypeNullable,
        createdAt $textType,
        FOREIGN KEY (studentId) REFERENCES users(id),
        FOREIGN KEY (courseId) REFERENCES courses(id)
      )
    ''');

    // Sensors table
    await db.execute('''
      CREATE TABLE sensors (
        id $idType,
        sensorId $textType UNIQUE,
        sensorName $textType,
        type $textType,
        classroom $textTypeNullable,
        status $textType,
        location $textTypeNullable,
        configuration $textTypeNullable,
        lastCalibration $textTypeNullable,
        lastMaintenance $textTypeNullable,
        firmwareVersion $textTypeNullable,
        createdAt $textType
      )
    ''');

    // Environmental data table
    await db.execute('''
      CREATE TABLE environmental_data (
        id $idType,
        sensorId $intType,
        classroom $textTypeNullable,
        temperature $realType,
        humidity $realType,
        co2Level $realType,
        lightLevel $realType,
        timestamp $textType,
        isAlert $intType DEFAULT 0,
        FOREIGN KEY (sensorId) REFERENCES sensors(id)
      )
    ''');

    // Engagement data table
    await db.execute('''
      CREATE TABLE engagement_data (
        id $idType,
        studentId $intType,
        courseId $intType,
        sessionDate $textType,
        participationCount $intType DEFAULT 0,
        attentionScore $realType DEFAULT 0,
        activityScore $realType DEFAULT 0,
        overallEngagementScore $realType DEFAULT 0,
        questionAsked $intTypeNullable,
        questionAnswered $intTypeNullable,
        notes $textTypeNullable,
        createdAt $textType,
        FOREIGN KEY (studentId) REFERENCES users(id),
        FOREIGN KEY (courseId) REFERENCES courses(id)
      )
    ''');

    // Notifications table
    await db.execute('''
      CREATE TABLE notifications (
        id $idType,
        userId $intType,
        type $textType,
        title $textType,
        message $textType,
        isRead $intType DEFAULT 0,
        createdAt $textType,
        actionLink $textTypeNullable,
        metadata $textTypeNullable,
        FOREIGN KEY (userId) REFERENCES users(id)
      )
    ''');

    // Resources table
    await db.execute('''
      CREATE TABLE resources (
        id $idType,
        resourceName $textType,
        type $textType,
        location $textTypeNullable,
        status $textType,
        serialNumber $textTypeNullable,
        lastMaintenance $textTypeNullable,
        nextMaintenance $textTypeNullable,
        notes $textTypeNullable,
        createdAt $textType
      )
    ''');

    // Resource bookings table
    await db.execute('''
      CREATE TABLE resource_bookings (
        id $idType,
        resourceId $intType,
        userId $intType,
        courseId $intTypeNullable,
        startTime $textType,
        endTime $textType,
        purpose $textTypeNullable,
        isApproved $intType DEFAULT 0,
        createdAt $textType,
        FOREIGN KEY (resourceId) REFERENCES resources(id),
        FOREIGN KEY (userId) REFERENCES users(id),
        FOREIGN KEY (courseId) REFERENCES courses(id)
      )
    ''');

    // Reports table
    await db.execute('''
      CREATE TABLE reports (
        id $idType,
        reportName $textType,
        type $textType,
        generatedBy $intType,
        startDate $textType,
        endDate $textType,
        filters $textTypeNullable,
        data $textTypeNullable,
        generatedAt $textType,
        FOREIGN KEY (generatedBy) REFERENCES users(id)
      )
    ''');

    // Student enrollments table
    await db.execute('''
      CREATE TABLE student_enrollments (
        id $idType,
        studentId $intType,
        courseId $intType,
        enrollmentDate $textType,
        status $textType DEFAULT 'active',
        FOREIGN KEY (studentId) REFERENCES users(id),
        FOREIGN KEY (courseId) REFERENCES courses(id),
        UNIQUE(studentId, courseId)
      )
    ''');
  }

  // User CRUD operations
  Future<int> createUser(UserModel user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await database;
    final maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> getUserById(int id) async {
    final db = await database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<UserModel>> getAllUsers() async {
    final db = await database;
    final maps = await db.query('users');
    return maps.map((map) => UserModel.fromMap(map)).toList();
  }

  Future<List<UserModel>> getUsersByRole(UserRole role) async {
    final db = await database;
    final maps = await db.query(
      'users',
      where: 'role = ?',
      whereArgs: [role.toString().split('.').last],
    );
    return maps.map((map) => UserModel.fromMap(map)).toList();
  }

  Future<int> updateUser(UserModel user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(int id) async {
    final db = await database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  // Course CRUD operations
  Future<int> createCourse(CourseModel course) async {
    final db = await database;
    return await db.insert('courses', course.toMap());
  }

  Future<List<CourseModel>> getAllCourses() async {
    final db = await database;
    final maps = await db.query('courses');
    return maps.map((map) => CourseModel.fromMap(map)).toList();
  }

  Future<List<CourseModel>> getCoursesByInstructor(int instructorId) async {
    final db = await database;
    final maps = await db.query(
      'courses',
      where: 'instructorId = ?',
      whereArgs: [instructorId],
    );
    return maps.map((map) => CourseModel.fromMap(map)).toList();
  }

  Future<CourseModel?> getCourseById(int id) async {
    final db = await database;
    final maps = await db.query('courses', where: 'id = ?', whereArgs: [id]);

    if (maps.isNotEmpty) {
      return CourseModel.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateCourse(CourseModel course) async {
    final db = await database;
    return await db.update(
      'courses',
      course.toMap(),
      where: 'id = ?',
      whereArgs: [course.id],
    );
  }

  // Student enrollment operations
  Future<int> enrollStudent(int studentId, int courseId) async {
    final db = await database;
    return await db.insert('student_enrollments', {
      'studentId': studentId,
      'courseId': courseId,
      'enrollmentDate': DateTime.now().toIso8601String(),
      'status': 'active',
    });
  }

  Future<List<CourseModel>> getStudentCourses(int studentId) async {
    final db = await database;
    final maps = await db.rawQuery(
      '''
      SELECT c.* FROM courses c
      INNER JOIN student_enrollments e ON c.id = e.courseId
      WHERE e.studentId = ? AND e.status = 'active'
    ''',
      [studentId],
    );
    return maps.map((map) => CourseModel.fromMap(map)).toList();
  }

  Future<List<UserModel>> getCourseStudents(int courseId) async {
    final db = await database;
    final maps = await db.rawQuery(
      '''
      SELECT u.* FROM users u
      INNER JOIN student_enrollments e ON u.id = e.studentId
      WHERE e.courseId = ? AND e.status = 'active'
    ''',
      [courseId],
    );
    return maps.map((map) => UserModel.fromMap(map)).toList();
  }

  // Attendance CRUD operations
  Future<int> createAttendance(AttendanceModel attendance) async {
    final db = await database;
    return await db.insert('attendance', attendance.toMap());
  }

  Future<List<AttendanceModel>> getAttendanceByCourse(
    int courseId,
    DateTime date,
  ) async {
    final db = await database;
    final dateStr = date.toIso8601String().split('T')[0];
    final maps = await db.query(
      'attendance',
      where: 'courseId = ? AND date LIKE ?',
      whereArgs: [courseId, '$dateStr%'],
    );
    return maps.map((map) => AttendanceModel.fromMap(map)).toList();
  }

  Future<List<AttendanceModel>> getAttendanceByStudent(int studentId) async {
    final db = await database;
    final maps = await db.query(
      'attendance',
      where: 'studentId = ?',
      whereArgs: [studentId],
      orderBy: 'date DESC',
    );
    return maps.map((map) => AttendanceModel.fromMap(map)).toList();
  }

  Future<int> updateAttendance(AttendanceModel attendance) async {
    final db = await database;
    return await db.update(
      'attendance',
      attendance.toMap(),
      where: 'id = ?',
      whereArgs: [attendance.id],
    );
  }

  // Sensor CRUD operations
  Future<int> createSensor(SensorModel sensor) async {
    final db = await database;
    return await db.insert('sensors', sensor.toMap());
  }

  Future<List<SensorModel>> getAllSensors() async {
    final db = await database;
    final maps = await db.query('sensors');
    return maps.map((map) => SensorModel.fromMap(map)).toList();
  }

  Future<List<SensorModel>> getSensorsByClassroom(String classroom) async {
    final db = await database;
    final maps = await db.query(
      'sensors',
      where: 'classroom = ?',
      whereArgs: [classroom],
    );
    return maps.map((map) => SensorModel.fromMap(map)).toList();
  }

  Future<int> updateSensor(SensorModel sensor) async {
    final db = await database;
    return await db.update(
      'sensors',
      sensor.toMap(),
      where: 'id = ?',
      whereArgs: [sensor.id],
    );
  }

  // Environmental data operations
  Future<int> createEnvironmentalData(EnvironmentalDataModel data) async {
    final db = await database;
    return await db.insert('environmental_data', data.toMap());
  }

  Future<List<EnvironmentalDataModel>> getEnvironmentalData(
    String classroom,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final db = await database;
    final maps = await db.query(
      'environmental_data',
      where: 'classroom = ? AND timestamp BETWEEN ? AND ?',
      whereArgs: [
        classroom,
        startDate.toIso8601String(),
        endDate.toIso8601String(),
      ],
      orderBy: 'timestamp DESC',
    );
    return maps.map((map) => EnvironmentalDataModel.fromMap(map)).toList();
  }

  Future<EnvironmentalDataModel?> getLatestEnvironmentalData(
    String classroom,
  ) async {
    final db = await database;
    final maps = await db.query(
      'environmental_data',
      where: 'classroom = ?',
      whereArgs: [classroom],
      orderBy: 'timestamp DESC',
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return EnvironmentalDataModel.fromMap(maps.first);
    }
    return null;
  }

  // Engagement data operations
  Future<int> createEngagementData(EngagementDataModel data) async {
    final db = await database;
    return await db.insert('engagement_data', data.toMap());
  }

  Future<List<EngagementDataModel>> getEngagementByStudent(
    int studentId,
  ) async {
    final db = await database;
    final maps = await db.query(
      'engagement_data',
      where: 'studentId = ?',
      whereArgs: [studentId],
      orderBy: 'sessionDate DESC',
    );
    return maps.map((map) => EngagementDataModel.fromMap(map)).toList();
  }

  Future<List<EngagementDataModel>> getEngagementByCourse(int courseId) async {
    final db = await database;
    final maps = await db.query(
      'engagement_data',
      where: 'courseId = ?',
      whereArgs: [courseId],
      orderBy: 'sessionDate DESC',
    );
    return maps.map((map) => EngagementDataModel.fromMap(map)).toList();
  }

  // Notification operations
  Future<int> createNotification(NotificationModel notification) async {
    final db = await database;
    return await db.insert('notifications', notification.toMap());
  }

  Future<List<NotificationModel>> getUserNotifications(int userId) async {
    final db = await database;
    final maps = await db.query(
      'notifications',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => NotificationModel.fromMap(map)).toList();
  }

  Future<List<NotificationModel>> getUnreadNotifications(int userId) async {
    final db = await database;
    final maps = await db.query(
      'notifications',
      where: 'userId = ? AND isRead = 0',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => NotificationModel.fromMap(map)).toList();
  }

  Future<int> markNotificationAsRead(int notificationId) async {
    final db = await database;
    return await db.update(
      'notifications',
      {'isRead': 1},
      where: 'id = ?',
      whereArgs: [notificationId],
    );
  }

  // Resource operations
  Future<int> createResource(ResourceModel resource) async {
    final db = await database;
    return await db.insert('resources', resource.toMap());
  }

  Future<List<ResourceModel>> getAllResources() async {
    final db = await database;
    final maps = await db.query('resources');
    return maps.map((map) => ResourceModel.fromMap(map)).toList();
  }

  Future<int> updateResource(ResourceModel resource) async {
    final db = await database;
    return await db.update(
      'resources',
      resource.toMap(),
      where: 'id = ?',
      whereArgs: [resource.id],
    );
  }

  Future<int> createResourceBooking(ResourceBookingModel booking) async {
    final db = await database;
    return await db.insert('resource_bookings', booking.toMap());
  }

  Future<List<ResourceBookingModel>> getResourceBookings(int resourceId) async {
    final db = await database;
    final maps = await db.query(
      'resource_bookings',
      where: 'resourceId = ?',
      whereArgs: [resourceId],
      orderBy: 'startTime DESC',
    );
    return maps.map((map) => ResourceBookingModel.fromMap(map)).toList();
  }

  // Report operations
  Future<int> createReport(ReportModel report) async {
    final db = await database;
    return await db.insert('reports', report.toMap());
  }

  Future<List<ReportModel>> getUserReports(int userId) async {
    final db = await database;
    final maps = await db.query(
      'reports',
      where: 'generatedBy = ?',
      whereArgs: [userId],
      orderBy: 'generatedAt DESC',
    );
    return maps.map((map) => ReportModel.fromMap(map)).toList();
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
