import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskPage extends StatefulWidget {
  final Function(Task) onAdd;

  const AddTaskPage({super.key, required this.onAdd});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final nameController = TextEditingController();
  final timeController = TextEditingController();
  final locationController = TextEditingController();

  bool remind = false;
  String remindType = "Chuông";

  void saveTask() {
    Task task = Task(
      name: nameController.text,
      time: timeController.text,
      location: locationController.text,
      remind: remind,
      remindType: remindType,
    );

    widget.onAdd(task);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thêm công việc")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Tên công việc"),
            ),
            TextField(
              controller: timeController,
              decoration: const InputDecoration(labelText: "Thời gian"),
            ),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Địa điểm"),
            ),

            Row(
              children: [
                Checkbox(
                    value: remind,
                    onChanged: (value) {
                      setState(() {
                        remind = value!;
                      });
                    }),
                const Text("Nhắc việc")
              ],
            ),

            DropdownButton<String>(
              value: remindType,
              items: const [
                DropdownMenuItem(value: "Chuông", child: Text("Chuông")),
                DropdownMenuItem(value: "Email", child: Text("Email")),
                DropdownMenuItem(value: "Thông báo", child: Text("Thông báo")),
              ],
              onChanged: (value) {
                setState(() {
                  remindType = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveTask,
              child: const Text("Lưu công việc"),
            )
          ],
        ),
      ),
    );
  }
}