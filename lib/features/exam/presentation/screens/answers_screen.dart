import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/args/answers_args.dart';
import 'package:exam/features/exam/presentation/widgets/question_review_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AnswersScreen extends StatelessWidget {
  final AnswersArgs args;

  const AnswersScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final resultsById = {for (final r in args.result.results) r.questionId: r};

    return Scaffold(
      appBar: AppBar(
        title: Text(UiStrings.answers, style: TextStyle(fontSize: 20.sp)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20.w),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: args.questions.length,
        separatorBuilder: (_, _) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          final question = args.questions[index];
          final result = resultsById[question.id];

          return QuestionReviewCard(
            question: question,
            selectedIds: result?.selectedAnswerIds ?? const {},
            correctIds:
                result?.correctAnswerIds ?? question.correctAnswerIds.toSet(),
          );
        },
      ),
    );
  }
}