import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_with_bloc/blocs/task_event.dart';
import 'package:task_manager_with_bloc/blocs/task_state.dart';

class TaskBloc extends Bloc<TaskEvent,TaskState> {

  //intialize bloc with initial state
  TaskBloc() : super(TaskState(
    tasks: []
  )){

  //get all tasks
  on<GetTasks>(( event, emit){

    //emit new state with current tasks
    emit(state.copyWith(
      tasks: state.tasks
    ));

  });


  // add task
  on<AddTask>((event,emit){

    emit(state.copyWith(
      tasks: [...state.tasks, event.task]
    ));

  });


  //remove task
  on<RemoveTask>((event,emit){

    emit(state.copyWith(
      tasks: state.tasks.where((task) => task.id != event.task.id).toList()
    ));    

  });
  }

 
  

  
  

}