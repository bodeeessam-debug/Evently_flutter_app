import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/core/app_provider/app_provider.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var provider = Provider.of<AppProvider>(context);
    var user = FirebaseAuth.instance.currentUser!;
    var theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: Column(
          children: [
            Center(child: Image.asset("assets/images/route.png", width: 104.w)),
            SizedBox(height: 16.h),
            Text(user.displayName ?? "", style: theme.textTheme.titleLarge),
            SizedBox(height: 8.h),
            Text(user.email ?? ""),
            SizedBox(height: 32.h),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.primaryColorDark,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.darkModeLabel,
                      style: theme.textTheme.titleLarge!.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 36.w,
                    height: 20.h,
                    child: Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        activeThumbColor: theme.primaryColor,
                        inactiveThumbColor: Colors.white,
                        value: provider.themeMode == ThemeMode.dark,
                        onChanged: (value) {
                          provider.changeTheme(
                            value ? ThemeMode.dark : ThemeMode.light,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  backgroundColor: theme.primaryColorDark,
                  showDragHandle: true,
                  context: context,
                  builder: (context) {
                    final localizations = AppLocalizations.of(context)!;
                    final provider = context.watch<AppProvider>();
                    return Container(
                      height: 150.h,
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {
                              provider.changeLanguage("en");
                            }
                            ,child: Row(
                            children: [
                              Expanded(child: Text(localizations.english)),
                              if(provider.langCode=="en")Icon(Icons.check, color: theme.primaryColor),
                            ],
                          ),
                          ),
                          SizedBox(height: 16.h,),
                          InkWell(
                            onTap: () {
                              provider.changeLanguage("ar");
                            }
                            ,child: Row(
                            children: [
                              Expanded(child: Text(localizations.arabic)),
                              if(provider.langCode=="ar")  Icon(Icons.check, color: theme.primaryColor),
                            ],
                          ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.primaryColorDark,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        localizations.language,
                        style: theme.textTheme.titleLarge!.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: theme.primaryColor,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.primaryColorDark,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: InkWell(
                onTap: () {
                  FirebaseAuth.instance.signOut();//hat5ly al current user = null
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                    return LoginScreen();
                  },));
                },
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        localizations.logoutButton,
                        style: theme.textTheme.titleLarge!.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    Icon(Icons.logout, color: Colors.red),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
