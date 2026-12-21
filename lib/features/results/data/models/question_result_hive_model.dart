
import 'package:hive_ce/hive.dart';

part 'question_result_hive_model.g.dart';

@HiveType(typeId: 3)
class QuestionResultHiveModel {
  @HiveField(0)
  final String questionId;

  @HiveField(1)
  final List<String> selectedAnswerIds;

  @HiveField(2)
  final List<String> correctAnswerIds;

  @HiveField(3)
  final bool isCorrect;

  const QuestionResultHiveModel({
    required this.questionId,
    required this.selectedAnswerIds,
    required this.correctAnswerIds,
    required this.isCorrect,
  });
}
