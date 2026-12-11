import 'package:dio/dio.dart';
import 'package:exam/config/network/api_constant.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';
import 'package:exam/features/exam/data/models/response/questions_response.dart';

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

  @GET(ApiConstants.getQuestionsOnExam)
  Future<QuestionsResponse> getQuestionsOnExam(
    @Query(ApiConstants.examQuery) String examId,
  );
}