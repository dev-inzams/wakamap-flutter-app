class SignupDetails {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  final String role;
  final String otpIdentifier;
  final bool isIdentifierPhone;
  SignupDetails({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
    this.role = '',
    this.isIdentifierPhone = false,
    this.otpIdentifier = '',
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'confirm_password': confirmPassword,
      'role': role,
    };
  }
}
