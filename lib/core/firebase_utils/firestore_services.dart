import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/models/event_data_model.dart';

abstract class FirestoreServices {
  /// 1- Firebase
  /// 2- Firestore
  /// CRUD

  static CollectionReference<EventDataModel> _getCollectionRef() {
    return FirebaseFirestore.instance
        .collection(EventDataModel.COLLECTION_NAME)
        .withConverter<EventDataModel>(
          fromFirestore: (snapshot, _) =>
              EventDataModel.fromFirestore(snapshot.data()!),
          toFirestore: (data, _) => data.toFirestore(),
        );

    /// Converter --> Json --> Dart Object

    /// toFirestore --> Json
    /// fromFirestore --> Json
  }

  /// write data to firestore [Create]
  static Future<bool> addNewEvent(EventDataModel data) async {
    try {
      var collectionRef = _getCollectionRef();
      var docRef = collectionRef.doc();
      data.eventID = docRef.id;
      await docRef.set(data);
      return Future.value(true);
    } catch (error) {
      print("😘 $error 😘");
      return Future.value(false);
    }
  }

  /// read data from firestore [Read]
  static Future<List<EventDataModel>> getDataFromFirestore(
    String categoryID,
  ) async {
    final collectionRef = _getCollectionRef().where(
      "categoryID",
      isEqualTo: categoryID,
    );
    final data = await collectionRef.get();

    List<EventDataModel> events = [];

    for (var element in data.docs) {
      events.add(element.data());
    }
    return events;
  }

  /// read data from firestore [Read]
  static Stream<QuerySnapshot<EventDataModel>> getStreamDataFromFirestore(
    String categoryID,
  ) {
    final collectionRef = _getCollectionRef().where(
      "categoryID",
      isEqualTo: categoryID,
    );
    return collectionRef.snapshots();
  }

  /// read data from firestore [Read]
  static Stream<QuerySnapshot<EventDataModel>>
  getStreamFavoriteDataFromFirestore() {
    final collectionRef = _getCollectionRef().where(
      "isFavorite",
      isEqualTo: true,
    );
    return collectionRef.snapshots();
  }




  /// update data from firestore [Update]
static Future<bool> updateDataFromFirestore(EventDataModel data) async {
  try {
    var collectionRef = _getCollectionRef();
    await collectionRef.doc(data.eventID).update(data.toFirestore());
    return true;
  } catch (error) {
    print("Update error: $error");
    return false;
  }
}

    /// delete data from firestore [Delete]
   static Future<void> deleteDataFromFirestore(EventDataModel data) async {
    try {
      var collectionRef = _getCollectionRef();
      await collectionRef.doc(data.eventID).delete();
    } catch (error) {}
  }
}
