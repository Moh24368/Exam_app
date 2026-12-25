import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:exam/features/exam/presentation/explore/widgets/subject_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SubjectsList extends StatelessWidget {
  final List<SubjectEntity> subjects;
  final String emptyMessage;
  final ValueChanged<SubjectEntity> onSubjectTap;

  const SubjectsList({
    super.key,
    required this.subjects,
    required this.emptyMessage,
    required this.onSubjectTap,
  });

  @override
  Widget build(BuildContext context) {
    if (subjects.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: AppTextStyle.subtitleStyle.copyWith(fontSize: 14.sp),
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 16.h),
      itemCount: subjects.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, index) {
        final subject = subjects[index];
        return SubjectCard(
          subject: subject,
          onTap: () => onSubjectTap(subject),
        );
      },
    );
  }
}