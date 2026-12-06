import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final source = imageUrl?.trim() ?? '';
    final ImageProvider<Object>? imageProvider = source.isEmpty
        ? null
        : source.startsWith('http://') || source.startsWith('https://')
        ? NetworkImage(source)
        : AssetImage(source);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
      child: Row(
        children: [
          if (icon != null)
            SizedBox(width: 50.w, height: 50.w, child: icon)
          else
            CircleAvatar(
              radius: 25.r,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: imageProvider,
              child: imageProvider == null
                  ? const Icon(Icons.person, color: Colors.black87)
                  : null,
            ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
                CustomText(
                  text: post,
                  fontSize: 13.sp,
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black54,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
