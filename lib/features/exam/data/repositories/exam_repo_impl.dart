import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam/features/exam/data/models/request/answer_submission_model.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/domain/entities/check_questions_parms.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDataSource remoteDataSource;

  ExamRepoImpl(this.remoteDataSource);

  @override
  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId) {
    return safeApiCall(tag: 'GetQuestions', () async {
      final response = await remoteDataSource.getQuestions(examId);
      return response.questions.map((q) => q.toEntity()).toList();
    });
  }

  @override
  Future<BaseResponse<ExamResultEntity>> checkQuestions(
    CheckQuestionsParams params,
  ) {
    return safeApiCall(tag: 'CheckQuestions', () async {
      final answers = <AnswerSubmissionModel>[];

      for (final question in params.questions) {
        final selected =
            params.selectedAnswers[question.id] ?? const <String>{};
        if (selected.isEmpty) continue; 

        answers.add(
          AnswerSubmissionModel(
            questionId: question.id,
            correct: _orderLikeServer(question, selected).join(','),
          ),
        );
      }

      final response = await remoteDataSource.checkQuestions(
        CheckQuestionsRequestBody(
          answers: answers,
          time: params.timeTaken.inMinutes,
        ),
      );
      return response.toEntity(questions: params.questions);
    });
  }


  List<String> _orderLikeServer(QuestionEntity q, Set<String> selected) {
    final inServerOrder = q.correctAnswerIds.where(selected.contains).toList();
    final extras = selected.where((k) => !q.correctAnswerIds.contains(k));
    return [...inServerOrder, ...extras];
  }
}