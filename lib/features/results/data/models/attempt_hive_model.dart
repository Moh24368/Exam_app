
import 'package:exam/features/results/data/models/question_hive_model.dart';
import 'package:exam/features/results/data/models/question_result_hive_model.dart';
import 'package:hive_ce/hive.dart';

part 'attempt_hive_model.g.dart';

@HiveType(typeId: 0)
class AttemptHiveModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String examId;

  @HiveField(2)
  final String examTitle;

  @HiveField(3)
  final String subjectName;

  @HiveField(4)
  final String? subjectIconUrl;

  @HiveField(5)
  final int examDurationInSeconds;

  @HiveField(6)
  final int timeTakenInSeconds;

  @HiveField(7)
  final int finishedAtMilliseconds;

  @HiveField(8)
  final List<QuestionHiveModel> questions;

  @HiveField(9)
  final List<QuestionResultHiveModel> results;

  @HiveField(10)
  final int correctCount;

  @HiveField(11)
  final int incorrectCount;

  @HiveField(12)
  final double percentage;

  const AttemptHiveModel({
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
