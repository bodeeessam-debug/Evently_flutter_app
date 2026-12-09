import 'package:evently_project/core/constant/app_category.dart';
import 'package:evently_project/core/service/toast_app.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:evently_project/modules/event/services/event_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class EventProvider extends ChangeNotifier {
  int tabIndex = 0;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  AppCategory category = categories.first;
  bool isLoading = false;
  EventService service = EventService();

  void changeIndex(int value) {
    tabIndex = value;
    category = categories[value];
    notifyListeners();
  }

  void changeDate(BuildContext context) {
    showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    ).then((value) {
      if(value == null)return;
      selectedDate = value;
      notifyListeners();
    });
  }

  void changeTime(BuildContext context) {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then((
      value,
    ) {
      if(value == null)return;
      selectedTime = value;
      notifyListeners();
    });
  }

  Future<void> addEvent(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      await service.addEvent(
        EventModel(
          title: titleController.text,
          categoryId: category.id,
          desc: descController.text,
          time: selectedTime!.format(context),
          date: selectedDate.toString(),

        ),
      );
      isLoading = false;
      notifyListeners();
      ToastApp.show(context: context, title: "Event added successfully");
      Navigator.pop(context);
    } catch (e) {
      ToastApp.show(context: context, title: e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
