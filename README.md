# Connected Digital Twin (CDT) App

A comprehensive Smart Classroom Management System built with Flutter that integrates IoT sensors for real-time monitoring and analytics.

## Features

### 1. User Management & Authentication
- ✅ Role-based authentication (Admin, Instructor, Student)
- ✅ Secure login with password hashing
- ✅ User registration with role selection
- ✅ Password recovery system
- ✅ Profile management

### 2. Real-Time Attendance Tracking
- ✅ IoT sensor simulation (RFID, Biometric, Facial Recognition)
- ✅ Automatic attendance marking
- ✅ Manual attendance editing by instructors
- ✅ Attendance reports by date, course, or student
- ✅ Real-time attendance statistics

### 3. Environmental Monitoring
- ✅ Real-time monitoring of:
  - Temperature (°C)
  - Humidity (%)
  - CO2 levels (PPM)
  - Lighting (Lux)
- ✅ Automated alerts when thresholds are exceeded
- ✅ Historical data visualization
- ✅ Classroom-specific monitoring

### 4. Student Engagement Analytics
- ✅ Participation tracking
- ✅ Attention score calculation
- ✅ Activity score monitoring
- ✅ Overall engagement scoring (0-100)
- ✅ Trend analysis and visualizations

### 5. Notification System
- ✅ In-app notifications
- ✅ Real-time alerts for:
  - Environmental issues
  - Low attendance
  - Low engagement
  - Equipment failures
- ✅ Notification badges and counters
- ✅ Mark as read functionality

### 6. Dashboard & Visualization
- ✅ Role-specific dashboards:
  - **Admin Dashboard**: System overview, user management, sensor configuration
  - **Instructor Dashboard**: Course management, attendance, engagement
  - **Student Dashboard**: Academic overview, course enrollment, performance
- ✅ Real-time status indicators
- ✅ Quick action buttons
- ✅ Statistics cards

### 7. Course Management
- ✅ Course creation and management
- ✅ Student enrollment
- ✅ Course scheduling
- ✅ Classroom assignment
- ✅ Instructor assignment

### 8. IoT Sensor Management
- ✅ Sensor registration and configuration
- ✅ Sensor status monitoring (Active, Inactive, Maintenance, Error)
- ✅ Firmware version tracking
- ✅ Calibration history
- ✅ Multiple sensor types support

### 9. Resource Management
- ✅ Equipment tracking (Projectors, Smartboards, Computers, etc.)
- ✅ Resource booking system
- ✅ Maintenance scheduling
- ✅ Availability status

### 10. Reporting
- ✅ Comprehensive report generation
- ✅ Multiple report types:
  - Attendance reports
  - Engagement reports
  - Environmental reports
  - Performance reports

## Demo Accounts

The app comes pre-loaded with demo accounts:

### Admin
- **Email**: admin@cdt.edu
- **Password**: admin123

### Instructor
- **Email**: instructor1@cdt.edu
- **Password**: instructor123

### Student
- **Email**: student1@cdt.edu
- **Password**: student123

## Tech Stack

- **Framework**: Flutter 3.10+
- **Database**: SQLite (sqflite)
- **State Management**: Provider
- **Charts**: FL Chart
- **Authentication**: SHA-256 password hashing
- **Data Persistence**: SharedPreferences
- **UI Components**: Material Design 3

## Database Schema

### Tables
1. **users** - User accounts with role-based access
2. **courses** - Course information and scheduling
3. **attendance** - Attendance records with IoT method tracking
4. **sensors** - IoT sensor configuration and status
5. **environmental_data** - Real-time environmental readings
6. **engagement_data** - Student engagement metrics
7. **notifications** - In-app notification system
8. **resources** - Equipment and resource tracking
9. **resource_bookings** - Resource reservation system
10. **reports** - Generated reports archive
11. **student_enrollments** - Course enrollment tracking

## Project Structure

```
lib/
├── database/
│   └── database_helper.dart       # SQLite database operations
├── models/
│   ├── user_model.dart            # User data model
│   ├── course_model.dart          # Course data model
│   ├── attendance_model.dart      # Attendance data model
│   ├── sensor_model.dart          # IoT sensor model
│   ├── environmental_data_model.dart
│   ├── engagement_model.dart
│   ├── notification_model.dart
│   ├── resource_model.dart
│   └── report_model.dart
├── providers/
│   ├── auth_provider.dart         # Authentication state management
│   ├── course_provider.dart       # Course data management
│   ├── attendance_provider.dart   # Attendance tracking
│   ├── environmental_provider.dart # Environmental monitoring
│   └── notification_provider.dart  # Notification management
├── services/
│   ├── auth_service.dart          # Authentication logic
│   ├── dummy_iot_service.dart     # IoT sensor simulation
│   └── data_seed_service.dart     # Demo data generation
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── forgot_password_screen.dart
│   ├── home_screen.dart
│   ├── profile_screen.dart
│   ├── notifications_screen.dart
│   └── dashboards/
│       ├── admin_dashboard.dart
│       ├── instructor_dashboard.dart
│       └── student_dashboard.dart
└── main.dart                      # App entry point
```

## Setup Instructions

### Prerequisites
- Flutter SDK 3.10 or higher
- Dart SDK 3.10 or higher
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation

1. **Clone the repository**
   ```bash
   cd cdt_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Key Features Implementation

### IoT Sensor Simulation
The app uses `DummyIoTService` to generate realistic sensor data:
- Temperature: 18-28°C with realistic variations
- Humidity: 30-70% 
- CO2: 400-1500 PPM
- Light: 200-600 Lux
- RFID detection: 95% success rate
- Facial recognition: 90% success rate
- Biometric: 98% success rate

### Real-Time Updates
- Environmental data updates every 5 seconds
- Automatic threshold checking
- Alert generation when limits exceeded

### Predictive Analytics (Future)
- At-risk student identification based on attendance patterns
- Performance prediction using engagement scores
- Resource utilization forecasting

### Scenario Simulation (Future)
- Teaching strategy simulation
- Environmental impact modeling
- Classroom optimization recommendations

## Database Migration to Production

To migrate from SQLite to a production database:

1. **PostgreSQL + TimescaleDB**
   - Install PostgreSQL
   - Add `postgres` package
   - Update database_helper.dart with PostgreSQL connection
   - TimescaleDB for time-series data

2. **Firebase**
   - Add firebase_core and cloud_firestore packages
   - Set up Firebase project
   - Update providers to use Firestore

## Future Enhancements

- [ ] LMS Integration (Moodle, Canvas, Blackboard)
- [ ] Real IoT hardware integration
- [ ] Advanced analytics dashboards with ML predictions
- [ ] Export reports to PDF/Excel
- [ ] Email notifications
- [ ] Multi-language support
- [ ] Dark mode
- [ ] Offline mode with sync
- [ ] Web and desktop versions
- [ ] Video streaming for remote classes
- [ ] AI-powered student behavior analysis

## Performance Optimization

- Database indexes on frequently queried fields
- Lazy loading for large datasets
- Pagination for lists
- Image caching
- Background data sync

## Security

- SHA-256 password hashing
- SQL injection prevention using parameterized queries
- Role-based access control
- Session management with SharedPreferences
- Input validation and sanitization

## Testing

Run tests:
```bash
flutter test
```

## License

This project is created for educational purposes.

## Support

For issues and questions, please refer to the documentation or contact the development team.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
