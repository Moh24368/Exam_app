import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';


class ExamResultEntity extends Equatable {
  final List<QuestionResultEntity> results;
  final int correctCount;
  final int incorrectCount;
  final String percentage;

  const ExamResultEntity({
    required this.results,
    required this.correctCount,
    required this.incorrectCount,
    required this.percentage,
  });

  int get total => correctCount + incorrectCount;

  @override
  List<Object?> get props => [
        results,
        correctCount,
        incorrectCount,
        percentage,
      ];
}