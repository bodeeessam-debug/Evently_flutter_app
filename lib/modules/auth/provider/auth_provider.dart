import 'package:evently_project/core/service/toast_app.dart';
import 'package:evently_project/core/theme/app_colors.dart';
import 'package:evently_project/core/theme/app_theme.dart';
import 'package:evently_project/modules/auth/services/auth_service.dart';
import 'package:evently_project/modules/layout/screens/layout_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = await AuthService.createAccount(
        name: name,
        email: email,
        password: password,
      );
      ToastApp.show(context: context, title: 'Please check your email.');
    } catch (e) {
      ToastApp.show(context: context, title: e.toString(),type: ToastType.error);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

Future<void> login({
required String email,
required String password,
required BuildContext context,
}) async {
  isLoading = true;
  notifyListeners();

  try{
    final user = await AuthService.login(email: email, password: password);
    if(user!.emailVerified){
      ToastApp.show(context: context, title: "Welcome back ${user.displayName}");
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return LayoutScreen();
      },));
    }else{
      ToastApp.show(context: context, title: 'Please check your email.');


    }

  }catch(e){
    ToastApp.show(context: context, title: e.toString(),type: ToastType.error);


  }finally {
    isLoading = false;
    notifyListeners();
  }
}
Future<void>resetPassword({required String email,required BuildContext context})async{
    isLoading = true;
    notifyListeners();
    await AuthService.resetPassword(email: email);
    isLoading = false;
    notifyListeners();
    ToastApp.show(context: context, title: "Please, check your email");
}

}
