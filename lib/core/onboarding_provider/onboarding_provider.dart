import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingProvider extends ChangeNotifier {
  int currentIndex = 0;
  PageController pageController = PageController();
  int totalPages = 3;

  void changeIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    if (currentIndex < totalPages - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousPage() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  Future<void> markOnboardingAsSeen()async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // await prefs.setBool("hasSeenOnboarding", true);

  }

}
