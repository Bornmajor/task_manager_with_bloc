import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_with_bloc/blocs/task_bloc.dart';
import 'package:task_manager_with_bloc/blocs/task_event.dart';
import 'package:task_manager_with_bloc/pages/create_tasks.dart';

class Tasks extends StatelessWidget {
  const Tasks({super.key});

  @override
  Widget build(BuildContext context) {
    final tasksList = context.watch<TaskBloc>().state.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task app",style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CreateTasks()),
              );
            },
            icon: Icon(Icons.add,size: 35,color:Colors.white),
          ),
        ],
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            if (tasksList.isEmpty)
             Center(
              child:Text(
                "No tasks",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
             ),
              
            ...tasksList.map(
              (task) => Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListTile(
                  title: Text(task.title),
                  trailing: IconButton(
                    onPressed: () {
                      //dispatch remove task event
                      context.read<TaskBloc>().add(RemoveTask(task));
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
