import 'package:equatable/equatable.dart';

class AnswerSubmissionEntity extends Equatable {
  final String questionId;
  final String answer;

  const AnswerSubmissionEntity({
    required this.questionId,
    required this.answer,
  });

  @override
  List<Object?> get props => [questionId, answer];
}