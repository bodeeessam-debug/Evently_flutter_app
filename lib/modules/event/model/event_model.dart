import 'package:firebase_auth/firebase_auth.dart';

class EventModel {
  String title;
  String id;
  List<String> userFav;
  String desc;
  String userId;
  String date;
  String time;
  String categoryId;

  EventModel({
    required this.title,
    required this.categoryId,
    required this.desc,
    required this.time,
    required this.date,
    this.userFav = const [],
    this.userId = "",
    this.id = "",
  });

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "desc": desc,
      "userId": FirebaseAuth.instance.currentUser!.uid,
      "date": date,
      "time": time,
      "categoryId": categoryId,
      "userFav": userFav,
      "id": id,
    };
  }

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      title: json["title"],
      categoryId: json["categoryId"],
      desc: json["desc"],
      time: json["time"],
      date: json["date"],
      userId: json["userId"],
      id: json["id"],
      userFav:
          json["userFav"].map<String>((e) {
            return e.toString();
          }).toList(),
    );
  }
}
