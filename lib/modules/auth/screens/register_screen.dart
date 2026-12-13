import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/auth/provider/auth_provider.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:evently_project/modules/auth/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // الـ Form Key للـ Validation
  final _formKey = GlobalKey<FormState>();

  // الـ Controllers لكل حقل
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // الـ RegEx البسيطة والعملية
  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$',
  );
  final RegExp _passwordRegex = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$',
  ); // 8 خانات، حروف وأرقام

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var localizations = AppLocalizations.of(context)!;

    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Consumer<AuthProvider>(
              builder: (context, provider, child) {
                return Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          "assets/logo/eventlyLogo.png",
                          width: 142.w,
                          color: theme.primaryColor,
                        ),
                      ),
                      SizedBox(height: 48.h),
                      Text(
                        localizations.createYourAccount,
                        style: theme.textTheme.titleMedium!.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Name Field
                      TextFormField(
                        controller: _nameController,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: localizations.enterYourName,
                          prefixIcon: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Image.asset(
                              "assets/icons/person_icn.png",
                              width: 24.w,
                              height: 24.h,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return localizations.pleaseEnterYourName;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Email Field
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: localizations.enterYourEmail,
                          prefixIcon: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Image.asset(
                              "assets/icons/email_icn.png",
                              width: 24.w,
                              height: 24.h,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return localizations.pleaseEnterYourEmail;
                          }
                          // استخدام hasMatch مع الـ RegEx
                          if (!_emailRegex.hasMatch(value.trim())) {
                            return localizations.pleaseEnterAValidEmail;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Password Field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: localizations.enterYourPassword,
                          prefixIcon: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Image.asset(
                              "assets/icons/pass_icn.png",
                              width: 24.w,
                              height: 24.h,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return localizations.pleaseEnterYourPassword;
                          }
                          // استخدام hasMatch للباسورد
                          if (!_passwordRegex.hasMatch(value)) {
                            return localizations.passwordRequirementError;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Confirm Password Field
                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: true,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: localizations.confirmYourPassword,
                          prefixIcon: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Image.asset(
                              "assets/icons/pass_icn.png",
                              width: 24.w,
                              height: 24.h,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return localizations.pleaseConfirmYourPassword;
                          }
                          if (value != _passwordController.text) {
                            return localizations.passwordsDoNotMatch;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 52.h),

                      // Elevated Button
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            provider.createAccount(
                              context: context,
                              name: _nameController.text,
                              email: _emailController.text,
                              password: _passwordController.text,
                            );
                          }
                        },
                        child: Center(
                          child: provider.isLoading ?CircularProgressIndicator():
                               Text(
                                  localizations.signUp,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      ),
                      SizedBox(height: 24.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            localizations.alreadyHaveAnAccount,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return LoginScreen();
                                  },
                                ),
                              );
                            },
                            child: Text(
                              localizations.loginAction,
                              style: theme.textTheme.titleMedium!.copyWith(
                                decoration: TextDecoration.underline,
                                fontSize: 14.sp,
                                decorationColor:
                                    theme.textTheme.titleMedium!.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 1,
                              color: theme.dividerColor,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'Or',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.primaryColorLight,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 1,
                              color: theme.dividerColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          theme.bottomNavigationBarTheme.backgroundColor,

                          side: BorderSide(color: theme.dividerColor),
                        ),
                        onPressed: provider.isLoading
                            ? null
                            : () {
                          provider.signInWithGoogle(context: context);
                        },
                        child: provider.isLoading
                            ? Center(child: CircularProgressIndicator())
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/icons/google_icn.png",
                              width: 24.w,
                              height: 24.h,
                            ),
                            SizedBox(width: 16.w),
                            Text(
                              "Sign up with Google",
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
