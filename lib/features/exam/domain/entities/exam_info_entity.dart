import 'package:equatable/equatable.dart';

class ExamInfoEntity extends Equatable {
  final String title;
  final String subjectName;
  final String? subjectIconUrl;

  const ExamInfoEntity({
    required this.title,
    required this.subjectName,
    required this.subjectIconUrl,
  });

  @override
  List<Object?> get props => [title, subjectName, subjectIconUrl];
}