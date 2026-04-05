import 'package:flutter/cupertino.dart';

class AuthViewModel extends ChangeNotifier{
  bool isLoading=false;
  TextEditingController mobileNumberController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordControllerReg = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  AuthViewModel() {
    passwordController.addListener(() {
      notifyListeners();
    });
    confirmPasswordController.addListener(() {
      notifyListeners();
    });
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

}