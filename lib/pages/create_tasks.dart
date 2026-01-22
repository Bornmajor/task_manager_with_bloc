import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_with_bloc/blocs/task_bloc.dart';
import 'package:task_manager_with_bloc/blocs/task_event.dart';
import 'package:task_manager_with_bloc/data/task.dart';
import 'package:uuid/uuid.dart';

class CreateTasks extends StatefulWidget {
  const CreateTasks({super.key});

  @override
  State<CreateTasks> createState() => _CreateTasksState();
}

class _CreateTasksState extends State<CreateTasks> {
  //unique id
  var uuid = Uuid();
  final TextEditingController _taskTitleController = TextEditingController();

  // Dispose controllers
  @override
  void dispose() {
    _taskTitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Task", style: TextStyle(color: Colors.white)),
         backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Create Tasks",
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            TextField(
              decoration: const InputDecoration(hintText: "Task title"),
              onChanged: (value) {
                _taskTitleController.text = value;
              },
            ),

            ElevatedButton(
              onPressed: () {
                //update list tasks state
                context.read<TaskBloc>().add(
                  AddTask(Task(id: uuid.v4(), title: _taskTitleController.text)),
                );

                //navigate back to tasks page
                Navigator.pop(context);
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
