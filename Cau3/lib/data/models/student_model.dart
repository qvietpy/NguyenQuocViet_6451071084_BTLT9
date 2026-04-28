import 'package:cloud_firestore/cloud_firestore.dart';

class StudentModel {
  String id;
  String name;
  int age;
  String major;

  StudentModel({required this.id, required this.name, required this.age, required this.major});

  factory StudentModel.fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>;
    return StudentModel(
      id: snap.id,
      name: data['name'] ?? '',
      age: data['age'] ?? 0,
      major: data['major'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "age": age,
    "major": major,
  };
}