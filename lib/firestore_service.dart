import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // Get a reference to the 'notes' collection
  final CollectionReference notes = 
      FirebaseFirestore.instance.collection('notes');

  // CREATE: Add a new note
  Future<void> addNote(String note) {
    return notes.add({
      'note': note,
      'timestamp': Timestamp.now(),
    });
  }

  // READ: Get notes as a stream
  Stream<QuerySnapshot> getNotes() {
    return notes.orderBy('timestamp', descending: true).snapshots();
  }

  // UPDATE: Update an existing note
  Future<void> updateNote(String docID, String newNote) {
    return notes.doc(docID).update({
      'note': newNote,
      'timestamp': Timestamp.now(),
    });
  }

  // DELETE: Delete a note
  Future<void> deleteNote(String docID) {
    return notes.doc(docID).delete();
  }
}