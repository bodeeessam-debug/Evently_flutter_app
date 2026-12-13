import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/auth/screens/login_screen.dart';
import 'package:evently_project/modules/event/screens/add_event_screen.dart';
import 'package:evently_project/modules/layout/screens/fav_screen.dart';
import 'package:evently_project/modules/layout/screens/home_screen.dart';
import 'package:evently_project/modules/layout/screens/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LayoutScreen extends StatefulWidget {
  LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  List<Widget> screens = [HomeScreen(), FavScreen(), ProfileScreen()];

  int tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: localizations.addEventScreenTitle,
        backgroundColor: theme.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(360),
        ),
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return AddEventScreen();
              },
            ),
          );
        },
      ),
      body: screens[tabIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tabIndex,


        onTap: (value) {
          tabIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/bttm_nav_home_icn.png"),
              size: 26,
            ),
            label: localizations.homeNavigationLabel,
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/bttm_nav_fav_icn.png"),
              size: 26,
            ),
            label: localizations.favoritesNavigationLabel,
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/bttm_nav_profile_icn.png"),
              size: 26,
            ),
            label: localizations.profileNavigationLabel,
          ),
        ],
      ),
    );
  }
}
