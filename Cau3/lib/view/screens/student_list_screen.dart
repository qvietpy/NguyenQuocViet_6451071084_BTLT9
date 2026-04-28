import 'package:flutter/material.dart';
import '../../data/services/student_service.dart';
import '../../data/models/student_model.dart';
import 'add_student_screen.dart';

class StudentListScreen extends StatelessWidget {
  final StudentService _service = StudentService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quản lý Sinh viên - 6451071084")),
      body: StreamBuilder<List<StudentModel>>(
        stream: _service.getStudents(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text("Đã có lỗi xảy ra"));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

          final students = snapshot.data ?? [];

          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Tuổi: ${student.age} - Ngành: ${student.major}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _service.deleteStudent(student.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddStudentScreen()),
        ),
      ),
    );
  }
}