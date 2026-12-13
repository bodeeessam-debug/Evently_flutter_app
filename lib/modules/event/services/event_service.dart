import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_project/modules/event/model/event_model.dart';

class EventService {
  var db = FirebaseFirestore.instance;
  Future<void> addEvent(EventModel event) async {
    var doc = db.collection("event").doc();
    event.id = doc.id;
    await doc.set(event.toMap());
  }

  Future<void> updateEvent(EventModel event) async {
    var doc = await db.collection("event").doc(event.id).update(event.toMap());
  }

  Future<void> deleteEvent(String eventId) {
    return db.collection('event').doc(eventId).delete();
  }
}
