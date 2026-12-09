import 'package:json_annotation/json_annotation.dart';

part 'answer_submission_model.g.dart';

@JsonSerializable(createFactory: false)
class AnswerSubmissionModel {
  final String questionId;
  final String correct; 

  const AnswerSubmissionModel({
    required this.questionId,
    required this.correct,
  });

  Map<String, dynamic> toJson() => _$AnswerSubmissionModelToJson(this);
}