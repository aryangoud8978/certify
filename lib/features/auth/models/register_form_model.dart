class RegisterFormModel {
  const RegisterFormModel({
    required this.fullName,
    required this.email,
    required this.role,
    required this.password,
  });

  final String fullName;
  final String email;
  final String role;
  final String password;
}
