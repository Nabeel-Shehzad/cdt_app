enum UserRole { admin, instructor, student }

class UserModel {
  final int? id;
  final String email;
  final String password;
  final String name;
  final UserRole role;
  final String? department;
  final String? contactNumber;
  final String? coursesTaught; // For instructors (comma-separated)
  final String? preferredTeachingMethods; // For instructors
  final String? enrollmentDetails; // For students
  final DateTime createdAt;
  final DateTime? lastLogin;

  UserModel({
    this.id,
    required this.email,
    required this.password,
    required this.name,
    required this.role,
    this.department,
    this.contactNumber,
    this.coursesTaught,
    this.preferredTeachingMethods,
    this.enrollmentDetails,
    DateTime? createdAt,
    this.lastLogin,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'name': name,
      'role': role.toString().split('.').last,
      'department': department,
      'contactNumber': contactNumber,
      'coursesTaught': coursesTaught,
      'preferredTeachingMethods': preferredTeachingMethods,
      'enrollmentDetails': enrollmentDetails,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      name: map['name'],
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == map['role'],
      ),
      department: map['department'],
      contactNumber: map['contactNumber'],
      coursesTaught: map['coursesTaught'],
      preferredTeachingMethods: map['preferredTeachingMethods'],
      enrollmentDetails: map['enrollmentDetails'],
      createdAt: DateTime.parse(map['createdAt']),
      lastLogin: map['lastLogin'] != null
          ? DateTime.parse(map['lastLogin'])
          : null,
    );
  }

  UserModel copyWith({
    int? id,
    String? email,
    String? password,
    String? name,
    UserRole? role,
    String? department,
    String? contactNumber,
    String? coursesTaught,
    String? preferredTeachingMethods,
    String? enrollmentDetails,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      role: role ?? this.role,
      department: department ?? this.department,
      contactNumber: contactNumber ?? this.contactNumber,
      coursesTaught: coursesTaught ?? this.coursesTaught,
      preferredTeachingMethods:
          preferredTeachingMethods ?? this.preferredTeachingMethods,
      enrollmentDetails: enrollmentDetails ?? this.enrollmentDetails,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}
