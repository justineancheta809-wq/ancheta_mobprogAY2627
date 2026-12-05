import 'custom_text.dart';
import 'custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;
  final VoidCallback? onTap;

  // icon -> image (asset or network) -> default person icon (fallback)
  Widget _leading() {
    final size = ScreenUtil().setSp(50);
    Widget child;
    if (icon != null) {
      child = icon!;
    } else if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      child = ClipOval(
        child: CustomImage(
          imageUrl: imageUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          fallback: Icon(Icons.person, size: size),
        ),
      );
    } else {
      child = Icon(Icons.person, size: size);
    }
    return SizedBox(
      width: size,
      child: Center(child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
        ),
      ),
    );
  }
}
