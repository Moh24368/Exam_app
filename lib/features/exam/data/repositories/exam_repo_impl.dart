import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_data_source.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepo)
class ExamsRepoImpl implements ExamRepo {
  final ExamRemoteDataSource remoteDataSource;

  ExamsRepoImpl(this.remoteDataSource);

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
}
