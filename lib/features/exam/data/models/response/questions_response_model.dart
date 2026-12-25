import 'package:exam/features/exam/data/models/response/question_meta_models.dart';
import 'package:exam/features/exam/data/models/response/question_model.dart';
import 'package:exam/features/exam/domain/entities/exam_content_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_info_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'questions_response_model.g.dart';

@JsonSerializable(createToJson: false)
class QuestionsResponseModel {
  final List<QuestionModel> questions;

  const QuestionsResponseModel({required this.questions});

  factory QuestionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseModelFromJson(json);

  ExamContentEntity toEntity() {
    final title = questions
        .map((q) => q.exam?.title)
        .whereType<String>()
        .firstOrNull;
    final subject = questions
        .map((q) => q.subject)
        .whereType<SubjectSummaryModel>()
        .firstOrNull;

    return ExamContentEntity(
      info: ExamInfoEntity(
        title: title ?? 'Exam',
        subjectName: subject?.name ?? 'Other',
        subjectIconUrl: subject?.icon,
      ),
      questions: questions.map((q) => q.toEntity()).toList(),
    );
  }
}
