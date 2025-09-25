import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/models/models_task.dart';
import 'package:task_manager/widget/task_widget.dart';
import 'package:uuid/uuid.dart';

import '../provider/task_provider.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? task;
  const TaskFormScreen({super.key, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String title, description, priority;
  DateTime? dueDate;
  late bool isCompleted;

  @override
  void initState() {
    super.initState();
    final task = widget.task;
    title = task?.title ?? '';
    description = task?.description ?? '';
    priority = task?.priority ?? 'Select';
    dueDate = task?.dueDate ?? DateTime.now();
    isCompleted = task?.isCompleted ?? false;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final newTask = Task(
      id: widget.task?.id ?? const Uuid().v4(),
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate!,
      isCompleted: isCompleted,
    );
    final provider = Provider.of<TaskProvider>(context, listen: false);
    widget.task == null
        ? provider.addTask(newTask)
        : provider.updateTask(newTask);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final taskStatus = isCompleted ? ' (Completed)' : ' (Incomplete)';
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade100,
        title: Text(
          widget.task == null ? 'Add Task' : 'Edit Task',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blueAccent,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              AppText(
                text: 'Title',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Container(
                width: 200, // Adjust width as needed
                height: 60, // Adjust height to make it more square
                child: TextFormField(
                  initialValue: title,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        8,
                      ), // Reduce radius for squarer edges
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  onSaved: (v) => title = v!,
                ),
              ),
              SizedBox(height: 15),
              AppText(
                text: 'Description',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Container(
                width: 200, // Adjust width as needed
                height: 60, // Adjust height to make it more square
                child: TextFormField(
                  initialValue: description,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        8,
                      ), // Reduce radius for squarer edges
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  onSaved: (v) => description = v!,
                ),
              ),
              SizedBox(height: 15),
              AppText(
                text: 'Priority',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Container(
                height: 60, // Adjust height as needed
                width: double.infinity, // or a fixed width like 200
                child: DropdownButtonFormField<String>(
                  value: priority,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  items: ['Select', 'Low', 'Medium', 'High']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => priority = v!),
                  onSaved: (v) => priority = v!,
                  validator: (v) => v == null || v == 'Select'
                      ? 'Please select a priority'
                      : null,
                ),
              ),
              SizedBox(height: 15),
              AppText(
                text: 'Due Date',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Due Date: ${dueDate!.toLocal().toString().split(' ')[0]}',
                      style: TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.calendar_today, size: 15),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: dueDate!,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() => dueDate = picked);
                        }
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              AppText(
                text: 'Status',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Container(
                height: 60,
                width: double.infinity, // or a fixed width like 200
                child: DropdownButtonFormField<bool>(
                  value: isCompleted,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: false, child: Text('Pending')),
                    DropdownMenuItem(value: true, child: Text('Completed')),
                  ],
                  onChanged: (v) => setState(() => isCompleted = v!),
                  onSaved: (v) => isCompleted = v!,
                  validator: (v) => v == null ? 'Please select status' : null,
                ),
              ),
              SizedBox(height: 40),
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: 10, minHeight: 50),
                child: ElevatedButton(
                  onPressed: _submit,
                  child: Text(
                    'Submit',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
