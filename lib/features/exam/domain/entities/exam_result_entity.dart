import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';


class ExamResultEntity extends Equatable {
  final List<QuestionResultEntity> results;

  const ExamResultEntity({required this.results});

  int get total => results.length;
  int get correctCount => results.where((r) => r.isCorrect).length;
  int get incorrectCount => total - correctCount;
  int get percentage =>
      total == 0 ? 0 : (correctCount * 100 / total).round();

  @override
  List<Object?> get props => [results];
}