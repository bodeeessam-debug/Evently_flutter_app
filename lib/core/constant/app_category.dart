import 'package:evently_project/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppCategory {
  String id;
  String name;
  String image;
  IconData icon;

  AppCategory({required this.id,required this.name,required this.image,required this.icon});

  String localizedName(AppLocalizations localizations) {
    return switch (id) {
      'sport' => localizations.eventCategorySport,
      'birthday' => localizations.eventCategoryBirthday,
      'meeting' => localizations.eventCategoryMeeting,
      'book_club' => localizations.eventCategoryBookClub,
      'exhibition' => localizations.eventCategoryExhibition,
      _ => name,
    };
  }


}

List<AppCategory> categories=[
  AppCategory(id: "sport", name: "Sport", image:"assets/categories/Sport.png" , icon: Icons.sports),
  AppCategory(id: "birthday", name: "Birthday", image:"assets/categories/Birthday.png" , icon: Icons.baby_changing_station),
  AppCategory(id: "meeting", name: "Meeting", image:"assets/categories/Meeting.png" , icon: Icons.meeting_room),
  AppCategory(id: "book_club", name: "Book Club", image:"assets/categories/Book_Club.png" , icon: Icons.book),
  AppCategory(id: "exhibition", name: "Exhibition", image:"assets/categories/Exhibition.png" , icon: Icons.add_chart),


];
