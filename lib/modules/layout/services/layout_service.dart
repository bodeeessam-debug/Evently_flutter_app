import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

// e howa doc wahed wel e.data howa al data ely gowa al doc dh.

class LayoutService {
  Future<List<EventModel>> getEvents(String categoryId) async {
    List<EventModel> events = [];
    var db = FirebaseFirestore.instance;
    var result;
    if (categoryId == "all") {
      result = await db
          .collection("event")
          .get(); //->> nategt al est3lam kolha.
    } else {
      result = await db
          .collection("event")
          .where("categoryId", isEqualTo: categoryId)
          .get(); //->> nategt al est3lam kolha.
    }
    for (var doc in result.docs) {
      events.add(EventModel.fromJson(doc.data()));
    }
    return events;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getEventsStream() {
    var db = FirebaseFirestore.instance;
    var result = db
        .collection("event")
        .snapshots(); //->> nategt al est3lam kolha.

    return result;
  }

  Future<void> toggleFav(EventModel event) async {
    var db = FirebaseFirestore.instance;
    if (event.userFav.contains(FirebaseAuth.instance.currentUser!.uid)) {
      event.userFav.remove(FirebaseAuth.instance.currentUser!.uid);
    } else {
      event.userFav.add(FirebaseAuth.instance.currentUser!.uid);
    }
    await db.collection("event").doc(event.id).update(event.toMap());
  }
  Future<List<EventModel>> getFavEvents() async {
    List<EventModel> events = [];
    var db = FirebaseFirestore.instance;
    var user = FirebaseAuth.instance.currentUser!.uid;
    var result = await db
          .collection("event").where("userFav",arrayContains: user)
          .get(); //->> nategt al est3lam kolha.

    for (var doc in result.docs) {
      events.add(EventModel.fromJson(doc.data()));
    }
    return events;
  }

}
