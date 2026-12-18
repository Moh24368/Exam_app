import 'package:equatable/equatable.dart';
import 'package:exam/features/exam/domain/entities/answer_entity.dart';
import 'package:exam/features/exam/domain/enums/question_type.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String text;
  final QuestionType type;
  final List<AnswerEntity> answers;

  final List<String> correctAnswerIds;

  const QuestionEntity({
    required this.id,
    required this.text,
    required this.type,
    required this.answers,
    required this.correctAnswerIds,
  });

  @override
  List<Object?> get props => [id, text, type, answers, correctAnswerIds];
}