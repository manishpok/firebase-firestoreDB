import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  //get the collection of the notes
  final CollectionReference notes = FirebaseFirestore.instance.collection(
    'notes',
  );

  //create the note
  Future<void> addNotes(String note) {
    return notes.add({"note": note, "timestamp": Timestamp.now()});
  }

  // read = get the note from the database
  Stream<QuerySnapshot> getNotesStream() {
    final noteStreams = notes
        .orderBy("timestamp", descending: false)
        .snapshots();

    return noteStreams;
  }

  //update the note

  Future<void> updateNote(String docsID, String newNote) {
    return notes.doc(docsID).update({
      'note': newNote,
      'timestamp': Timestamp.now(),
    });
  }

  //delete the note
  Future<void> deleteNote(String docsID) {
    return notes.doc(docsID).delete();
  }
}
