import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_data_source.dart';
import 'package:exam/features/exam/data/models/request/answer_submission_model.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/domain/entities/answer_submission_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDataSource remoteDataSource;

  ExamRepoImpl(this.remoteDataSource);

  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects() {
    return safeApiCall(() async {
      final response = await remoteDataSource.getAllSubjects();
      return response.subjects?.map((s) => s.toEntity()).toList() ?? [];
    }, tag: 'GetAllSubjects');
  }

  @override
  Future<BaseResponse<List<ExamEntity>>> getExamsBySubject(String subjectId) {
    return safeApiCall(() async {
      final response = await remoteDataSource.getExamsOnSubject(subjectId);
      return response.exams
              ?.where((e) => e.active ?? true)
              .map((e) => e.toEntity())
              .toList() ??
          [];
    }, tag: 'GetExamsBySubject');
  }

  @override
  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId) {
    return safeApiCall(() async {
      final response = await remoteDataSource.getQuestions(examId);
      return response.questions.map((q) => q.toEntity()).toList();
    }, tag: 'GetQuestions');
  }

  @override
  Future<BaseResponse<ExamResultEntity>> checkQuestions({
    required List<AnswerSubmissionEntity> answers,
    required Duration timeTaken,
  }) {
    return safeApiCall(() async {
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
    }, tag: 'CheckQuestions');
  }
}