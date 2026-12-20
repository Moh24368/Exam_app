
import 'dart:convert';

import 'package:exam/features/exam/domain/entities/answer_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';

abstract final class AttemptMapper {
  static String encode(AttemptEntity attempt) => jsonEncode({
        'id': attempt.id,
        'examId': attempt.examId,
        'examTitle': attempt.examTitle,
        'subjectName': attempt.subjectName,
        'subjectIconUrl': attempt.subjectIconUrl,
        'examDurationSeconds': attempt.examDuration.inSeconds,
        'timeTakenSeconds': attempt.timeTaken.inSeconds,
        'finishedAt': attempt.finishedAt.toIso8601String(),
        'questions': attempt.questions.map(_questionToJson).toList(),
        'results': attempt.result.results.map(_resultToJson).toList(),
      });

  static AttemptEntity decode(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;

    final results = _maps(json['results'])
        .map(_resultFromJson)
        .toList();

    return AttemptEntity(
      id: json['id'] as String,
      examId: json['examId'] as String,
      examTitle: json['examTitle'] as String,
      subjectName: json['subjectName'] as String,
      subjectIconUrl: json['subjectIconUrl'] as String?,
      examDuration: Duration(
        seconds: json['examDurationSeconds'] as int,
      ),
      timeTaken: Duration(
        seconds: json['timeTakenSeconds'] as int,
      ),
      finishedAt: DateTime.parse(json['finishedAt'] as String),
      questions: _maps(json['questions'])
          .map(_questionFromJson)
          .toList(),
      result: _buildExamResult(results),
    );
  }

  static ExamResultEntity _buildExamResult(
    List<QuestionResultEntity> results,
  ) {
    final correctCount = results.where((r) => r.isCorrect).length;
    final incorrectCount = results.length - correctCount;

    final percentage = results.isEmpty
        ? '0'
        : ((correctCount / results.length) * 100).toStringAsFixed(0);

    return ExamResultEntity(
      results: results,
      correctCount: correctCount,
      incorrectCount: incorrectCount,
      percentage: percentage,
    );
  }

  static List<Map<String, dynamic>> _maps(Object? value) =>
      (value as List).cast<Map<String, dynamic>>();

  static Map<String, dynamic> _questionToJson(QuestionEntity q) => {
        'id': q.id,
        'text': q.text,
        'type': q.type.name,
        'answers': q.answers
            .map((a) => {
                  'id': a.id,
                  'text': a.text,
                })
            .toList(),
        'correctAnswerIds': q.correctAnswerIds,
      };

  static QuestionEntity _questionFromJson(
    Map<String, dynamic> json,
  ) =>
      QuestionEntity(
        id: json['id'] as String,
        text: json['text'] as String,
        type: QuestionType.values.byName(json['type'] as String),
        answers: _maps(json['answers'])
            .map((a) => AnswerEntity(
                  id: a['id'] as String,
                  text: a['text'] as String,
                ))
            .toList(),
        correctAnswerIds: List<String>.from(
          json['correctAnswerIds'] as List,
        ),
      );

  static Map<String, dynamic> _resultToJson(
    QuestionResultEntity r,
  ) =>
      {
        'questionId': r.questionId,
        'selectedAnswerIds': r.selectedAnswerIds.toList(),
        'correctAnswerIds': r.correctAnswerIds.toList(),
        'isCorrect': r.isCorrect,
      };

  static QuestionResultEntity _resultFromJson(
    Map<String, dynamic> json,
  ) =>
      QuestionResultEntity(
        questionId: json['questionId'] as String,
        selectedAnswerIds: Set<String>.from(
          json['selectedAnswerIds'] as List,
        ),
        correctAnswerIds: Set<String>.from(
          json['correctAnswerIds'] as List,
        ),
        isCorrect: json['isCorrect'] as bool,
      );
}
