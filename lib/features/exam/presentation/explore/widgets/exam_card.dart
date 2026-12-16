import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/presentation/explore/widgets/subject_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamCard extends StatelessWidget {
  final ExamEntity exam;
  final String iconUrl;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.iconUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10.r);
    return Material(
      color: Colors.white,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: AppColors.black10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubjectIcon(url: iconUrl, size: 56.r),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            exam.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.bodyStyle.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '${exam.duration} ${UiStrings.minutes}',
                          style: AppTextStyle.bodyStyle.copyWith(
                            fontSize: 12.sp,
                            color: AppColors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${exam.numberOfQuestions} ${UiStrings.question}',
                      style: AppTextStyle.subtitleStyle.copyWith(
                        fontSize: 13.sp,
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
