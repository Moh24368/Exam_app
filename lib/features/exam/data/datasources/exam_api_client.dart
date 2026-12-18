import 'package:dio/dio.dart';
import 'package:exam/config/network/api_constant.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/data/models/response/check_questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';
import 'package:exam/features/exam/data/models/response/questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'exam_api_client.g.dart';

@lazySingleton
@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ExamApiClient {
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(ApiConstants.getAllSubjects)
  Future<SubjectsResponse> getAllSubjects();

  @GET(ApiConstants.getExamsBySubject)
  Future<ExamsResponse> getExamsOnSubject(
    @Query(ApiConstants.subjectQuery) String subjectId,
  );

  @GET(ApiConstants.questions)
  Future<QuestionsResponseModel> getQuestions(
    @Query(ApiConstants.examQuery) String examId,
  );

  @POST(ApiConstants.checkQuestions)
  Future<CheckQuestionsResponseModel> checkQuestions(
    @Body() CheckQuestionsRequestBody body,
  );
}