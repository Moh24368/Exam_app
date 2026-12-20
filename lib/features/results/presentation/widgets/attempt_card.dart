import 'dart:math' as math;
import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/args/answers_args.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/presentation/widgets/attempt_icon.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AttemptCard extends StatelessWidget {
  final AttemptEntity attempt;

  const AttemptCard({super.key, required this.attempt});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final minutesTaken = math.max(1, (attempt.timeTaken.inSeconds / 60).ceil());

    return Card(
      margin: EdgeInsets.zero,
      elevation: 3,
      shadowColor: AppColors.darkGray,
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(
          color: AppColors.lightBlue,
          width: 0.8,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () => context.pushNamed(
          PageRoutesName.answers,
          extra: AnswersArgs(
            questions: attempt.questions,
            result: attempt.result,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              AttemptIcon(url: attempt.subjectIconUrl),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            attempt.examTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          UiStrings.minutes(attempt.examDuration.inMinutes),
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      UiStrings.questionsCount(attempt.totalQuestions),
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.gray,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      UiStrings.correctedAnswersIn(
                        attempt.correctCount,
                        minutesTaken,
                      ),
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: colors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
