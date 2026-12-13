import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../provider/auth_provider.dart';

class ResetPassword extends StatelessWidget {
  AuthProvider provider;
  ResetPassword({super.key, required this.provider});

  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var localizations = AppLocalizations.of(context)!;
    return ChangeNotifierProvider.value(
      value: provider,
      child: Scaffold(
        appBar: AppBar(
          foregroundColor:theme.secondaryHeaderColor ,
          title: Text(localizations.resetPasswordScreenTitle,),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<AuthProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  SizedBox(
                    height: 32.h,
                  ),
                  Center(
                      child: Image.asset(
                        "assets/images/reset_password.png",
                        width: 343.w,
                      )),
                  SizedBox(
                    height: 32.h,
                  ),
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
                  SizedBox(
                    height: 32.h,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        provider.resetPassword(
                            context: context, email: emailController.text);
                      },
                      child: Center(
                          child: provider.isLoading
                              ? CircularProgressIndicator()
                              : Text(localizations.resetPasswordButton,style: TextStyle(color: Colors.white),)))
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
