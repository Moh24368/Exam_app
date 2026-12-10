import 'package:dio/dio.dart';
import 'package:exam/config/network/api_constant.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/data/models/response/check_questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/questions_response_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'exam_api_client.g.dart';
@RestApi()
@lazySingleton
abstract class ExamApiClient {
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(ApiConstants.questions)
  Future<QuestionsResponseModel> getQuestions(@Query('exam') String examId);

  @POST(ApiConstants.checkQuestions)
  Future<CheckQuestionsResponseModel> checkQuestions(
    @Body() CheckQuestionsRequestBody body,
  );
}
