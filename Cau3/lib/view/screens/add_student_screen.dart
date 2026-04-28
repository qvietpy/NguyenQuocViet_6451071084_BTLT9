import 'package:flutter/material.dart';
import '../../data/services/student_service.dart';

class AddStudentScreen extends StatefulWidget {
  @override
  _AddStudentScreenState createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _majorController = TextEditingController();
  final StudentService _service = StudentService();

  void _submit() {
    final name = _nameController.text;
    final age = int.tryParse(_ageController.text) ?? 0;
    final major = _majorController.text;

    if (name.isNotEmpty && major.isNotEmpty && age > 0) {
      _service.addStudent(name, age, major);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thêm Sinh viên mới")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Họ và tên")),
            TextField(controller: _ageController, decoration: const InputDecoration(labelText: "Tuổi"), keyboardType: TextInputType.number),
            TextField(controller: _majorController, decoration: const InputDecoration(labelText: "Chuyên ngành")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text("Lưu sinh viên"))
          ],
        ),
      ),
    );
  }
}