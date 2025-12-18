
import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String id;
  final String title;
  final String?  description;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
     this.description,
    required this.isCompleted,
  });

  @override
  List<Object> get props => [id, title, isCompleted];
}
