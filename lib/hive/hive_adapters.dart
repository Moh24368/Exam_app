import 'package:hive_ce/hive_ce.dart';
import 'package:exam/features/results/data/models/exam_attempt_local_model.dart';
import 'package:exam/features/results/data/models/question_local_model.dart';
import 'package:exam/features/results/data/models/question_result_local_model.dart';

@GenerateAdapters([
  AdapterSpec<ExamAttemptLocalModel>(),
  AdapterSpec<QuestionLocalModel>(),
  AdapterSpec<AnswerLocalModel>(),
  AdapterSpec<QuestionResultLocalModel>(),
])
part 'hive_adapters.g.dart';
