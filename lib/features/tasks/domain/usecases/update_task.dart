
import 'package:myapp/core/usecases/usecase.dart';
import 'package:myapp/features/tasks/domain/entities/task.dart';
import 'package:myapp/features/tasks/domain/repositories/task_repository.dart';

class UpdateTask implements UseCase<void, Task> {
  final TaskRepository repository;

  UpdateTask(this.repository);

  @override
  Future<void> call(Task task) {
    return repository.updateTask(task);
  }
}
