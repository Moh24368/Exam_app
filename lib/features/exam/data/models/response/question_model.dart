import 'package:exam/core/utils/split_keys.dart';
import 'package:exam/features/exam/data/models/response/answer_model.dart';
import 'package:exam/features/exam/data/models/response/question_meta_models.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_model.g.dart';

@JsonSerializable(createToJson: false)
class QuestionModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'question')
  final String text;
  final List<AnswerModel> answers;
  final String correct;

  const QuestionModel({
    required this.id,
    required this.text,
    required this.answers,
    required this.correct,
    this.exam,
    this.subject,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  QuestionEntity toEntity() {
    final correctIds = splitKeys(correct).toList();

    return QuestionEntity(
      id: id,
      text: text,
      type: correctIds.length > 1
          ? QuestionType.multipleChoice
          : QuestionType.singleChoice,
      answers: answers.map((a) => a.toEntity()).toList(),
      correctAnswerIds: correctIds,
    );
  }

  @JsonKey(fromJson: _examFromJson)
  final ExamSummaryModel? exam;
  @JsonKey(fromJson: _subjectFromJson)
  final SubjectSummaryModel? subject;

  static ExamSummaryModel? _examFromJson(Object? json) =>
      json is Map<String, dynamic> ? ExamSummaryModel.fromJson(json) : null;

  static SubjectSummaryModel? _subjectFromJson(Object? json) =>
      json is Map<String, dynamic> ? SubjectSummaryModel.fromJson(json) : null;
}
