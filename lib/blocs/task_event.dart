//create abstract class for events
import 'package:task_manager_with_bloc/data/task.dart';

abstract class TaskEvent {}

//create event for adding task
class AddTask extends TaskEvent {
  final Task task;
  
  AddTask(this.task);
}

//create event for removing task
class RemoveTask extends TaskEvent{
  final Task task;

  RemoveTask(this.task);

}

//get all tasks event
class GetTasks extends TaskEvent{}