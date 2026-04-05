class AuthValidation {
  static String? validateName(String value) {
    if (value.isEmpty) {
      return "Please enter your name";
    }
    return null;
  }

  static String? validateMobile(String value) {
    if (value.isEmpty) {
      return "Please enter mobile number";
    }

    if (value.length != 10) {
      return "Enter valid 10 digit mobile number";
    }

    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) {
      return "Please enter password";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  static String? validateConfirmPassword(
      String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return "Please confirm password";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }

    return null;
  }

  static String? validateRegister({
    required String name,
    required String mobile,
    required String password,
    required String confirmPassword,
  }) {
    return validateName(name) ??
        validateMobile(mobile) ??
        validatePassword(password) ??
        validateConfirmPassword(password, confirmPassword);
  }
}