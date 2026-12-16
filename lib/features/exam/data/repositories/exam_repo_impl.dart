
import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam/features/exam/data/models/request/answer_submission_model.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/domain/entities/answer_submission_entity.dart';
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
  Future<BaseResponse<ExamResultEntity>> checkQuestions({
    required List<AnswerSubmissionEntity> answers,
    required Duration timeTaken,
  }) {
    return safeApiCall(tag: 'CheckQuestions', () async {
      final response = await remoteDataSource.checkQuestions(
        CheckQuestionsRequestBody(
          answers: answers
              .map(
                (answer) => AnswerSubmissionModel(
                  questionId: answer.questionId,
                  correct: answer.answer,
                ),
              )
              .toList(),
          time: timeTaken.inMinutes,
        ),
      );

      return response.toEntity();
    });
  }
}
