import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student_model.dart';

class StudentService {
  final CollectionReference studentCollection = FirebaseFirestore.instance.collection('students');

  Stream<List<StudentModel>> getStudents() {
    return studentCollection.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => StudentModel.fromSnapshot(doc)).toList());
  }

  Future<void> addStudent(String name, int age, String major) {
    return studentCollection.add({
      'name': name,
      'age': age,
      'major': major,
    });
  }

  Future<void> deleteStudent(String id) {
    return studentCollection.doc(id).delete();
  }
}