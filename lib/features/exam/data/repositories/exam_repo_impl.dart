import 'package:exam/features/exam/data/datasources/remote/exam_remote_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';

@Injectable(as: ExamRepo)
class ExamsRepoImpl implements ExamRepo {
  final ExamRemoteDataSource remoteDataSource;

  ExamsRepoImpl(this.remoteDataSource);

  @override
  Future<List<SubjectEntity>> getallSubjects() async {
    final response = await remoteDataSource.getAllSubjects();
    return response.subjects?.map((s) => s.toEntity()).toList() ?? [];
  }

  @override
  Future<List<ExamEntity>> getExamsBySubject(String subjectId) async {
    final response = await remoteDataSource.getExamsOnSubject(subjectId);
    return response.exams
            ?.where((e) => e.active ?? true)
            .map((e) => e.toEntity())
            .toList() ??
        [];
  }

  @override
  Future<List<QuestionEntity>> getQuestionsByExam(String examId) async {
    final response = await remoteDataSource.getQuestionsOnExam(examId);
    return response.questions?.map((q) => q.toEntity()).toList() ?? [];
  }
}