import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/exam_content_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetQuestionsUseCase {
  final ExamRepo _examRepo;
  GetQuestionsUseCase(this._examRepo);

Future<BaseResponse<ExamContentEntity>> call(String examId) =>
      _examRepo.getQuestions(examId);
}