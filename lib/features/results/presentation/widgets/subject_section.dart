import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/presentation/widgets/attempt_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubjectSection extends StatelessWidget {
  final String subject;
  final List<AttemptEntity> attempts;

  const SubjectSection({
    super.key,
    required this.subject,
    required this.attempts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        Text(
          subject,
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 12.h),
        for (final attempt in attempts) ...[
          AttemptCard(attempt: attempt),
          SizedBox(height: 16.h),
        ],
      ],
    );
  }
}