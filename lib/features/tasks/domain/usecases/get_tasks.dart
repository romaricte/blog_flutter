
import 'package:myapp/core/usecases/usecase.dart';
import 'package:myapp/features/tasks/domain/entities/task.dart';
import 'package:myapp/features/tasks/domain/repositories/task_repository.dart';

class GetTasks implements UseCase<List<Task>, NoParams> {
  final TaskRepository repository;

  GetTasks(this.repository);

  @override
  Future<List<Task>> call(NoParams params) {
    return repository.getTasks();
  }
}
