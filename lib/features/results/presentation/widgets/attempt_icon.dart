import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AttemptIcon extends StatelessWidget {
  final String? url;

  const AttemptIcon({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(Icons.assignment_outlined, size: 40.w);
    final iconUrl = url;

    return SizedBox(
      width: 60.w,
      height: 71.w,
      child: iconUrl == null || iconUrl.isEmpty
          ? fallback
          : CachedNetworkImage(
              imageUrl: iconUrl,
              fit: BoxFit.contain,
              placeholder: (_, _) => fallback,
              errorWidget: (_, _, _) => fallback,
            ),
    );
  }
}
