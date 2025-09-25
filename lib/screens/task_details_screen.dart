import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/models/models_task.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;
  const TaskDetailScreen({super.key, required this.task});
  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late Task task;
  List<String> baconData = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    task = widget.task;
    fetchBaconData();
  }

  Future<void> fetchBaconData() async {
    final url = Uri.parse(
      'https://baconipsum.com/api/?type=all-meat&paras=2&start-with-lorem=1',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      setState(() {
        baconData = List<String>.from(data);
        isLoading = false;
      });
    } else {
      setState(() {
        baconData = ['Failed to load data'];
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade100,
        title: const Text(
          'Task Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blueAccent,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              task.title,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Priority:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              task.priority,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Due:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(task.dueDate.toLocal().toString().split(' ')[0]),
            SizedBox(height: 10),
            Text(
              'Description:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              task.description,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Status:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              task.isCompleted ? 'Completed' : 'Pending',
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
            SizedBox(height: 10),
            Text(''),
            SizedBox(
              height: 400, // You can adjust height as needed
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: baconData.length,
                      itemBuilder: (context, index) {
                        return ListTile(title: Text(baconData[index]));
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
