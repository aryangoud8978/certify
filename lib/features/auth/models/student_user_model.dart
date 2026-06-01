class StudentUserModel {
  const StudentUserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.role,
    required this.status,
  });

  final String uid;
  final String fullName;
  final String email;
  final String role;
  final String status;

  Map<String, Object?> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'role': role,
      'status': status,
    };
  }
}
