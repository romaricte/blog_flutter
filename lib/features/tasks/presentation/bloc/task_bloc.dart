
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:myapp/features/tasks/domain/entities/task.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
  }

  void _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      final tasks = [
        const Task(id: '1', title: 'Faire les courses', description: 'Lait, Oeufs, Pain', isCompleted: false),
        const Task(id: '2', title: 'Apprendre Flutter', description: 'Finir le chapitre sur BLoC', isCompleted: true),
        const Task(id: '3', title: 'Créer une super application', description: 'Penser à la navigation', isCompleted: false),
      ];
      emit(TaskLoaded(tasks: tasks));
    } catch (e) {
      emit(const TaskError(message: 'Impossible de charger les tâches.'));
    }
  }

  void _onAddTask(AddTask event, Emitter<TaskState> emit) {
    if (state is TaskLoaded) {
      final currentState = state as TaskLoaded;
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(), // ID unique simple
        title: event.title,
        description: event.description,
        isCompleted: false,
      );

      // Créer une nouvelle liste en ajoutant la nouvelle tâche
      final updatedTasks = List<Task>.from(currentState.tasks)..add(newTask);

      // Émettre le nouvel état avec la liste à jour
      emit(TaskLoaded(tasks: updatedTasks));
    }
  }
}
