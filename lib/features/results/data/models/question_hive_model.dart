
import 'package:hive_ce/hive.dart';

part 'question_hive_model.g.dart';

@HiveType(typeId: 1)
class QuestionHiveModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String text;

  @HiveField(2)
  final int type;

  @HiveField(3)
  final List<AnswerHiveModel> answers;

  @HiveField(4)
  final List<String> correctAnswerIds;

  const QuestionHiveModel({
    required this.id,
    required this.text,
    required this.type,
    required this.answers,
    required this.correctAnswerIds,
  });
}

@HiveType(typeId: 2)
class AnswerHiveModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String text;

  const AnswerHiveModel({
    required this.id,
    required this.text,
  });
}
