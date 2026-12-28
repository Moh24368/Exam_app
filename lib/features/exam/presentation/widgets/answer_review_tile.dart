
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

enum AnswerReviewStatus { correct, wrong, neutral }


class AnswerReviewTile extends StatelessWidget {
  final String text;
  final QuestionType type;
  final bool isSelected;
  final AnswerReviewStatus status;

  const AnswerReviewTile({
    super.key,
    required this.text,
    required this.type,
    required this.isSelected,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final (background, border, iconColor) = switch (status) {
      AnswerReviewStatus.correct => (
          Colors.green.withValues(alpha: 0.2),
          Colors.green,
          Colors.green,
        ),
      AnswerReviewStatus.wrong => (
          Colors.red.withValues(alpha: 0.2),
          Colors.red,
          Colors.red,
        ),
      AnswerReviewStatus.neutral => (
          colors.surfaceContainerHighest,
          Colors.transparent,
          colors.primary,
        ),
    };

    final icon = switch (type) {
      QuestionType.singleChoice => isSelected
          ? Icons.radio_button_checked
          : Icons.radio_button_unchecked,
      QuestionType.multipleChoice =>
        isSelected ? Icons.check_box : Icons.check_box_outline_blank,
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 24.w, color: iconColor),
          SizedBox(width: 12.w),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14.sp))),
        ],
      ),
    );
  }
}