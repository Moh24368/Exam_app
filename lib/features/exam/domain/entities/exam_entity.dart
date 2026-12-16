import 'package:equatable/equatable.dart';

class ExamEntity extends Equatable {
  final String id;
  final String title;
  final int duration;
  final int numberOfQuestions;
  final String subjectId;

  const ExamEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.numberOfQuestions,
    required this.subjectId,
  });

  @override
  List<Object?> get props => [id, title, duration, numberOfQuestions, subjectId];
}