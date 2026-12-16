import 'package:exam/features/exam/data/models/request/answer_submission_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_questions_request_body.g.dart';

@JsonSerializable(createFactory: false, explicitToJson: true)
class CheckQuestionsRequestBody {
  final List<AnswerSubmissionModel> answers;
  final int time;

  const CheckQuestionsRequestBody({required this.answers, required this.time});

  Map<String, dynamic> toJson() => _$CheckQuestionsRequestBodyToJson(this);
}