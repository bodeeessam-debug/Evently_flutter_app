import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppProvider extends ChangeNotifier{
  ThemeMode themeMode = ThemeMode.light;
String langCode = "en";
void changeTheme(ThemeMode mode){
  themeMode = mode;
  notifyListeners();
}
void changeLanguage(String lang){
  langCode=lang;
  notifyListeners();
}




}