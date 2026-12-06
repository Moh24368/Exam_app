import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/check_questions_parms.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckQuestionsUseCase {
  final ExamRepo _examRepo;
  CheckQuestionsUseCase(this._examRepo);

  Future<BaseResponse<ExamResultEntity>> call(CheckQuestionsParams params) =>
      _examRepo.checkQuestions(params);
}
