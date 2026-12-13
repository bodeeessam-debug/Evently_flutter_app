import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/auth/provider/auth_provider.dart';
import 'package:evently_project/modules/auth/screens/register_screen.dart';
import 'package:evently_project/modules/auth/screens/reset_password.dart';
import 'package:evently_project/modules/auth/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                  key: formKey,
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
                        localizations.loginToYourAccount,
                        style: theme.textTheme.titleMedium!.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Email Field
                      TextFormField(
                        controller: emailController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return localizations.emailIsRequired;
                          } else if (!RegExp(
                            r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$',
                          ).hasMatch(value)) {
                            return localizations.invalidEmail;
                          }
                          return null;
                        },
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
                      ),
                      SizedBox(height: 16.h),

                      // Password Field
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return localizations.pleaseEnterAPassword;
                          }
                          return null;
                        },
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
                      ),
                      SizedBox(height: 8.h),

                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ResetPassword(
                                    provider: AuthProvider(),
                                  );
                                },
                              ),
                            );
                          },
                          child: Text(
                            localizations.forgetPassword,
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontSize: 14.sp,
                              decoration: TextDecoration.underline,
                              decorationColor:
                                  theme.textTheme.titleMedium!.color,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 48.h),

                      // Login Button
                      ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () {
                                if (formKey.currentState!.validate()) {
                                  provider.login(
                                    email: emailController.text,
                                    password: passwordController.text,
                                    context: context,
                                  );
                                }
                              },
                        child: Center(
                          child: provider.isLoading
                              ? CircularProgressIndicator()
                              : Text(
                                  localizations.loginButton,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      ),
                      SizedBox(height: 48.h),

                      // Don't have an account Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            localizations.dontHaveAnAccount,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RegisterScreen(),
                                ),
                              );
                            },
                            child: Text(
                              localizations.signupAction,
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
                                    "Login with Google",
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
