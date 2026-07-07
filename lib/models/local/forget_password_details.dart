class ForgetPasswordDetails {
  final String email;
  final String phone;
  final String otpIdentifier;
  final bool isIdentifierPhone;

  ForgetPasswordDetails({
    this.email = '',
    this.phone = '',
    this.otpIdentifier = '',
    this.isIdentifierPhone = false,
  });
}
