
import 'package:myapp/core/usecases/usecase.dart';
import 'package:myapp/features/tasks/domain/entities/task.dart';
import 'package:myapp/features/tasks/domain/repositories/task_repository.dart';

class AddTask implements UseCase<void, Task> {
  final TaskRepository repository;

  AddTask(this.repository);

  @override
  Future<void> call(Task task) {
    return repository.addTask(task);
  }
}
