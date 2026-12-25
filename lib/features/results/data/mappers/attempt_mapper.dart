import 'package:exam/features/exam/domain/entities/answer_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/question_result_entity.dart';
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:exam/features/results/data/models/exam_attempt_local_model.dart';
import 'package:exam/features/results/data/models/question_local_model.dart';
import 'package:exam/features/results/data/models/question_result_local_model.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';

abstract final class AttemptMapper {
  static ExamAttemptLocalModel toLocalDb(AttemptEntity attempt) {
    return ExamAttemptLocalModel(
      id: attempt.id,
      examId: attempt.examId,
      examTitle: attempt.examTitle,
      subjectName: attempt.subjectName,
      subjectIconUrl: attempt.subjectIconUrl,
      examDurationInSeconds: attempt.examDuration.inSeconds,
      timeTakenInSeconds: attempt.timeTaken.inSeconds,
      finishedAtMilliseconds: attempt.finishedAt.millisecondsSinceEpoch,
      questions: attempt.questions.map(_questionToLocalDb).toList(),
      results: attempt.result.results.map(_resultToLocalDb).toList(),
      correctCount: attempt.result.correctCount,
      incorrectCount: attempt.result.incorrectCount,
      percentage: double.parse(attempt.result.percentage.replaceAll('%', '')),
    );
  }

  static AttemptEntity fromLocalDb(ExamAttemptLocalModel model) {
    return AttemptEntity(
      id: model.id,
      examId: model.examId,
      examTitle: model.examTitle,
      subjectName: model.subjectName,
      subjectIconUrl: model.subjectIconUrl,
      examDuration: Duration(seconds: model.examDurationInSeconds),
      timeTaken: Duration(seconds: model.timeTakenInSeconds),
      finishedAt: DateTime.fromMillisecondsSinceEpoch(
        model.finishedAtMilliseconds,
      ),
      questions: model.questions.map(_questionFromLocalDb).toList(),
      result: ExamResultEntity(
        results: model.results.map(_resultFromLocalDb).toList(),
        correctCount: model.correctCount,
        incorrectCount: model.incorrectCount,
        percentage: '${model.percentage}%',
      ),
    );
  }

  static QuestionLocalModel _questionToLocalDb(QuestionEntity question) {
    return QuestionLocalModel(
      id: question.id,
      text: question.text,
      type: question.type.index,
      answers: question.answers
          .map((answer) => AnswerLocalModel(id: answer.id, text: answer.text))
          .toList(),
      correctAnswerIds: question.correctAnswerIds,
    );
  }

  static QuestionEntity _questionFromLocalDb(QuestionLocalModel model) {
    return QuestionEntity(
      id: model.id,
      text: model.text,
      type: QuestionType.values[model.type],
      answers: model.answers
          .map((answer) => AnswerEntity(id: answer.id, text: answer.text))
          .toList(),
      correctAnswerIds: model.correctAnswerIds,
    );
  }

  static QuestionResultLocalModel _resultToLocalDb(
    QuestionResultEntity result,
  ) {
    return QuestionResultLocalModel(
      questionId: result.questionId,
      selectedAnswerIds: result.selectedAnswerIds.toList(),
      correctAnswerIds: result.correctAnswerIds.toList(),
      isCorrect: result.isCorrect,
    );
  }

  static QuestionResultEntity _resultFromLocalDb(
    QuestionResultLocalModel model,
  ) {
    return QuestionResultEntity(
      questionId: model.questionId,
      selectedAnswerIds: model.selectedAnswerIds.toSet(),
      correctAnswerIds: model.correctAnswerIds.toSet(),
      isCorrect: model.isCorrect,
    );
  }
}
