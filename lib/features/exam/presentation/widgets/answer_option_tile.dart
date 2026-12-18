
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AnswerOptionTile extends StatelessWidget {
  final String text;
  final QuestionType type;
  final bool isSelected;
  final VoidCallback? onTap;

  const AnswerOptionTile({
    super.key,
    required this.text,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final icon = switch (type) {
      QuestionType.singleChoice => isSelected
          ? Icons.radio_button_checked
          : Icons.radio_button_unchecked,
      QuestionType.multipleChoice =>
        isSelected ? Icons.check_box : Icons.check_box_outline_blank,
    };

    return Material(
      color: isSelected
          ? colors.primaryContainer
          : colors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Row(
            children: [
              Icon(icon, size: 20.w, color: colors.primary),
              SizedBox(width: 12.w),
              Expanded(child: Text(text, style: TextStyle(fontSize: 14.sp))),
            ],
          ),
        ),
      ),
    );
  }
}