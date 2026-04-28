import 'package:flutter/material.dart';
import '../../data/services/firestore_service.dart';
import '../../data/models/task_model.dart';

class HomeScreen extends StatelessWidget {
  final FirestoreService _service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("To-do List Firestore - 6451071084")),
      body: StreamBuilder<List<TaskModel>>(
        stream: _service.getTasks(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text("Đã có lỗi xảy ra"));
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());

          final tasks = snapshot.data ?? [];

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Dismissible(
                key: Key(task.id),
                background: Container(color: Colors.red, child: Icon(Icons.delete, color: Colors.white)),
                onDismissed: (direction) => _service.deleteTask(task.id),
                child: CheckboxListTile(
                  title: Text(task.title, style: TextStyle(decoration: task.isDone ? TextDecoration.lineThrough : null)),
                  value: task.isDone,
                  onChanged: (val) => _service.updateTaskStatus(task.id, val!),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Thêm công việc"),
        content: TextField(controller: controller, decoration: InputDecoration(hintText: "Nhập tiêu đề...")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                _service.addTask(controller.text);
                Navigator.pop(context);
              }
            },
            child: Text("Lưu"),
          )
        ],
      ),
    );
  }
}