import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/presentation/widgets/answer_review_tile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuestionReviewCard extends StatelessWidget {
  final QuestionEntity question;
  final Set<String> selectedIds;
  final Set<String> correctIds;

  const QuestionReviewCard({
    super.key,
    required this.question,
    required this.selectedIds,
    required this.correctIds,
  });

  AnswerReviewStatus _statusOf(String answerId) {
    if (correctIds.contains(answerId)) return AnswerReviewStatus.correct;
    if (selectedIds.contains(answerId)) return AnswerReviewStatus.wrong;
    return AnswerReviewStatus.neutral;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 3,
      shadowColor: theme.shadowColor,
      color: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.r),
        side: BorderSide(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.text,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 16.h),
            for (final answer in question.answers) ...[
              AnswerReviewTile(
                text: answer.text,
                type: question.type,
                isSelected: selectedIds.contains(answer.id),
                status: _statusOf(answer.id),
              ),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}
