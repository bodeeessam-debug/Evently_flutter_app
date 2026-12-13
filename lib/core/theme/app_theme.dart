import 'package:evently_project/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppTheme {
  static ThemeData light = ThemeData(
    secondaryHeaderColor: Colors.black,
    shadowColor: Colors.black,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      elevation: 0,
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: Color(0xffB9B9B9),
    ),
    unselectedWidgetColor:  Color(0xffB9B9B9),
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
    scaffoldBackgroundColor: AppColors.lightBg,
    primaryColor: AppColors.lightPrimary,
    primaryColorLight: AppColors.lightPrimary,
    primaryColorDark: Colors.white,
    dividerColor: Color(0xffF0F0F0),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        color: AppColors.lightTextSec,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
      ),
      titleLarge: TextStyle(
        color: AppColors.lightText,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.lightPrimary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        elevation: 0,

        backgroundColor: AppColors.lightPrimary,
        padding: EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xffF0F0F0), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xffF0F0F0), width: 1),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xffF0F0F0), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xffF0F0F0), width: 1),
      ),
      filled: true,
      fillColor: Colors.white, // -->> lon al background.
      hintStyle: TextStyle(
        color: Color(0xff686868),
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      ),
    ),
  );
  static ThemeData dark = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0xff000F30),
      elevation: 0,
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: Color(0xffB9B9B9),
    ),
    unselectedWidgetColor:  Color(0xffF4F7FF),

    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
    shadowColor: AppColors.darkPrimary,
    secondaryHeaderColor: Colors.white,
    scaffoldBackgroundColor: AppColors.darkBg,
    primaryColor: AppColors.darkPrimary,
    primaryColorLight: Colors.white,
    primaryColorDark: Color(0xff001440),
    dividerColor: Color(0xff002D8F),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        color: AppColors.darkTextSec,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
      ),
      titleLarge: TextStyle(
        color: AppColors.darkText,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.darkPrimary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(

      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(8),
        backgroundColor: AppColors.darkPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16.r),
        ),
        elevation: 0,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xff002D8F), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xff002D8F), width: 1),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xff002D8F), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Color(0xff002D8F), width: 1),
      ),
      filled: true,
      fillColor: Color(0xff001440), // -->> lon al background.
      hintStyle: TextStyle(
        color: Color(0xffD6D6D6),
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      ),
    ),
  );
}
