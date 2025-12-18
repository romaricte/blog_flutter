
import 'package:myapp/core/usecases/usecase.dart';
import 'package:myapp/features/tasks/domain/repositories/task_repository.dart';

class DeleteTask implements UseCase<void, String> {
  final TaskRepository repository;

  DeleteTask(this.repository);

  @override
  Future<void> call(String id) {
    return repository.deleteTask(id);
  }
}
