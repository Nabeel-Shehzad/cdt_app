import '../database/database_helper.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/sensor_model.dart';
import '../models/resource_model.dart';
import 'auth_service.dart';

class DataSeedService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final AuthService _authService = AuthService();

  Future<void> seedDatabase() async {
    try {
      // Check if data already exists
      final users = await _dbHelper.getAllUsers();
      if (users.isNotEmpty) {
        print('Database already seeded');
        return;
      }

      print('Seeding database...');

      // Seed users
      await _seedUsers();

      // Seed courses
      await _seedCourses();

      // Seed sensors
      await _seedSensors();

      // Seed resources
      await _seedResources();

      // Seed enrollments
      await _seedEnrollments();

      print('Database seeding completed');
    } catch (e) {
      print('Error seeding database: $e');
    }
  }

  Future<void> _seedUsers() async {
    // Create admins
    await _authService.register(
      email: 'aseel@pmu.edu.sa',
      password: 'admin123',
      name: 'Aseel',
      role: UserRole.admin,
      department: 'IT Department',
      contactNumber: '+1234567890',
    );

    // Create instructors
    await _authService.register(
      email: 'zaher.salah@pmu.edu.sa',
      password: 'instructor123',
      name: 'Dr. Zaher salah',
      role: UserRole.instructor,
      department: 'Computer Science',
      contactNumber: '+1234567892',
    );

    // Create students
    await _authService.register(
      email: 'mariam@pmu.edu.sa',
      password: 'student123',
      name: 'Mariam',
      role: UserRole.student,
      department: 'Computer Science',
      contactNumber: '+1234567895',
    );
  }

  Future<void> _seedCourses() async {
    final instructors = await _dbHelper.getUsersByRole(UserRole.instructor);

    final courses = [
      CourseModel(
        courseCode: 'CS101',
        courseName: 'Introduction to Programming',
        department: 'Computer Science',
        instructorId: instructors[0].id!,
        schedule: 'Mon/Wed 9:00-10:30 AM',
        classroom: 'Room 101',
        maxCapacity: 30,
      ),
      CourseModel(
        courseCode: 'CS201',
        courseName: 'Data Structures and Algorithms',
        department: 'Computer Science',
        instructorId: instructors[0].id!,
        schedule: 'Tue/Thu 11:00 AM-12:30 PM',
        classroom: 'Room 102',
        maxCapacity: 25,
      ),
    ];

    for (var course in courses) {
      await _dbHelper.createCourse(course);
    }
  }

  Future<void> _seedSensors() async {
    final classrooms = ['Room 101', 'Room 102'];

    int sensorCount = 1;
    for (var classroom in classrooms) {
      // Temperature sensor
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'TEMP-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'Temperature Sensor - $classroom',
          type: SensorType.temperature,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Ceiling',
          firmwareVersion: '2.1.0',
          lastCalibration: DateTime.now().subtract(const Duration(days: 30)),
        ),
      );
      sensorCount++;

      // Humidity sensor
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'HUM-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'Humidity Sensor - $classroom',
          type: SensorType.humidity,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Wall',
          firmwareVersion: '2.0.5',
          lastCalibration: DateTime.now().subtract(const Duration(days: 25)),
        ),
      );
      sensorCount++;

      // CO2 sensor
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'CO2-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'CO2 Sensor - $classroom',
          type: SensorType.co2,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Near Door',
          firmwareVersion: '1.9.2',
          lastCalibration: DateTime.now().subtract(const Duration(days: 20)),
        ),
      );
      sensorCount++;

      // Light sensor
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'LIGHT-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'Light Sensor - $classroom',
          type: SensorType.light,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Center Ceiling',
          firmwareVersion: '2.2.1',
          lastCalibration: DateTime.now().subtract(const Duration(days: 35)),
        ),
      );
      sensorCount++;

      // RFID reader
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'RFID-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'RFID Reader - $classroom',
          type: SensorType.rfid,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Entrance',
          firmwareVersion: '3.0.0',
          lastCalibration: DateTime.now().subtract(const Duration(days: 15)),
        ),
      );
      sensorCount++;

      // Camera
      await _dbHelper.createSensor(
        SensorModel(
          sensorId: 'CAM-${sensorCount.toString().padLeft(3, '0')}',
          sensorName: 'Engagement Camera - $classroom',
          type: SensorType.camera,
          classroom: classroom,
          status: SensorStatus.active,
          location: '$classroom - Front',
          firmwareVersion: '4.1.2',
          lastCalibration: DateTime.now().subtract(const Duration(days: 40)),
        ),
      );
      sensorCount++;
    }
  }

  Future<void> _seedResources() async {
    final resources = [
      ResourceModel(
        resourceName: 'Smart Projector - Room 101',
        type: ResourceType.projector,
        location: 'Room 101',
        status: ResourceStatus.available,
        serialNumber: 'PROJ-101-001',
        lastMaintenance: DateTime.now().subtract(const Duration(days: 60)),
        nextMaintenance: DateTime.now().add(const Duration(days: 30)),
      ),
      ResourceModel(
        resourceName: 'Interactive Smartboard - Room 102',
        type: ResourceType.smartboard,
        location: 'Room 102',
        status: ResourceStatus.available,
        serialNumber: 'SB-102-001',
        lastMaintenance: DateTime.now().subtract(const Duration(days: 45)),
        nextMaintenance: DateTime.now().add(const Duration(days: 45)),
      ),
      ResourceModel(
        resourceName: 'Instructor Computer - Room 201',
        type: ResourceType.computer,
        location: 'Room 201',
        status: ResourceStatus.available,
        serialNumber: 'PC-201-001',
        lastMaintenance: DateTime.now().subtract(const Duration(days: 30)),
        nextMaintenance: DateTime.now().add(const Duration(days: 60)),
      ),
      ResourceModel(
        resourceName: 'HD Camera System - Room 202',
        type: ResourceType.camera,
        location: 'Room 202',
        status: ResourceStatus.available,
        serialNumber: 'CAM-202-001',
        lastMaintenance: DateTime.now().subtract(const Duration(days: 50)),
        nextMaintenance: DateTime.now().add(const Duration(days: 40)),
      ),
      ResourceModel(
        resourceName: 'Wireless Microphone Set - Room 301',
        type: ResourceType.microphone,
        location: 'Room 301',
        status: ResourceStatus.available,
        serialNumber: 'MIC-301-001',
        lastMaintenance: DateTime.now().subtract(const Duration(days: 20)),
        nextMaintenance: DateTime.now().add(const Duration(days: 70)),
      ),
    ];

    for (var resource in resources) {
      await _dbHelper.createResource(resource);
    }
  }

  Future<void> _seedEnrollments() async {
    final students = await _dbHelper.getUsersByRole(UserRole.student);
    final courses = await _dbHelper.getAllCourses();

    // Enroll each student in 2-4 courses
    for (var student in students) {
      final numCourses = 2 + (student.id! % 3); // 2-4 courses
      final enrolledCourses = <int>{};

      while (enrolledCourses.length < numCourses) {
        final courseIndex = student.id! % courses.length;
        final courseId = courses[courseIndex].id!;

        if (!enrolledCourses.contains(courseId)) {
          await _dbHelper.enrollStudent(student.id!, courseId);
          enrolledCourses.add(courseId);
        }
      }
    }
  }
}
