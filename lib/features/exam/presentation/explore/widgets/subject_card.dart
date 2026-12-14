import 'package:exam/core/theme/app_colors.dart';
import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubjectCard extends StatelessWidget {
  final SubjectEntity subject;
  final VoidCallback onTap;

  const SubjectCard({super.key, required this.subject, required this.onTap});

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
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: AppColors.black10),
          ),
          child: Row(
            children: [
              SubjectIcon(url: subject.icon, size: 36.r),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  subject.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.titleStyle.copyWith(fontSize: 16.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SubjectIcon extends StatelessWidget {
  final String url;
  final double size;

  const SubjectIcon({super.key, required this.url, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final empty = SizedBox.square(dimension: size);
    if (url.isEmpty) return empty;

    return SizedBox.square(
      dimension: size,
      child: Image.network(
        url,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => empty,
      ),
    );
  }
}
