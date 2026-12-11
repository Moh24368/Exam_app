import 'package:equatable/equatable.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final List<String> answers;
  final String type;
  final String correctKey;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correctKey,
  });

  @override
  List<Object?> get props => [id, question, answers, type, correctKey];
}
