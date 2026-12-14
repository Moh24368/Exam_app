import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/presentation/explore/widgets/subject_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

typedef StartExamArgs = ({ExamEntity exam, SubjectEntity subject});

class StartExamScreen extends StatelessWidget {
  final ExamEntity exam;
  final SubjectEntity subject;

  const StartExamScreen({super.key, required this.exam, required this.subject});

  List<String> get _instructions => [
    'This exam has ${exam.numberOfQuestions} questions.',
    'You have ${exam.duration} minutes to finish it.',
    'Make sure you have a stable internet connection.',
    'Do not close the app until you submit your answers.',
  ];

  void _startExam(BuildContext context) {
    context.pushNamed(
      PageRoutesName.exam,
      extra: {'examId': exam.id, 'duration': exam.duration},
    );
  }

  @override
  Widget build(BuildContext context) {
    final secondary = AppTextStyle.subtitleStyle.copyWith(fontSize: 14.sp);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SubjectIcon(url: subject.icon, size: 40.w),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      subject.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.titleStyle.copyWith(fontSize: 18.sp),
                    ),
                  ),
                  Text(
                    '${exam.duration} Minutes',
                    style: AppTextStyle.bodyStyle.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.blue,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: exam.title,
                      style: AppTextStyle.bodyStyle.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: '  |  ${exam.numberOfQuestions} Question',
                      style: secondary,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              const Divider(color: AppColors.black10),
              SizedBox(height: 16.h),
              Text(
                'Instructions',
                style: AppTextStyle.titleStyle.copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: 12.h),
              for (final instruction in _instructions)
                Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('•  ', style: secondary),
                      Expanded(child: Text(instruction, style: secondary)),
                    ],
                  ),
                ),
              SizedBox(height: 32.h),
              ElevatedButton(
                onPressed: () => _startExam(context),
                child: const Text('Start'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
