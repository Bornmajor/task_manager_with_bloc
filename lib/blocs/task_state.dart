import 'package:equatable/equatable.dart';

class TaskState extends Equatable{
   //define states
   final List tasks;
   
   //constructor
  const TaskState({
    this.tasks = const [],
    });

    //create copy method easy updates
    TaskState copyWith({
      List? tasks
    }){
      return TaskState(
        tasks: tasks ?? this.tasks
      );
    }

  //override props for equatable
  @override
  List<Object?> get props => [tasks];
}