import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetQuestionsUseCase {
  final ExamRepo _examRepo;
  GetQuestionsUseCase(this._examRepo);

  Future<BaseResponse<List<QuestionEntity>>> call(String examId) =>
      _examRepo.getQuestions(examId);
}