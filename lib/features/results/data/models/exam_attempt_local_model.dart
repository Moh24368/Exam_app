import 'package:exam/features/results/data/models/question_local_model.dart';
import 'package:exam/features/results/data/models/question_result_local_model.dart';

class ExamAttemptLocalModel {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final String? subjectIconUrl;
  final int examDurationInSeconds;
  final int timeTakenInSeconds;
  final int finishedAtMilliseconds;
  final List<QuestionLocalModel> questions;
  final List<QuestionResultLocalModel> results;
  final int correctCount;
  final int incorrectCount;
  final double percentage;

  const ExamAttemptLocalModel({
    required this.id,
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.subjectIconUrl,
    required this.examDurationInSeconds,
    required this.timeTakenInSeconds,
    required this.finishedAtMilliseconds,
    required this.questions,
    required this.results,
    required this.correctCount,
    required this.incorrectCount,
    required this.percentage,
  });
}
