import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirestoreService {
  final CollectionReference taskCollection = FirebaseFirestore.instance.collection('tasks');

  Stream<List<TaskModel>> getTasks() {
    return taskCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => TaskModel.fromSnapshot(doc)).toList());
  }

  Future<void> addTask(String title) {
    return taskCollection.add({
      'title': title,
      'isDone': false,
      'createdAt': DateTime.now(),
    });
  }

  Future<void> updateTaskStatus(String id, bool status) {
    return taskCollection.doc(id).update({'isDone': status});
  }

  Future<void> deleteTask(String id) {
    return taskCollection.doc(id).delete();
  }
}