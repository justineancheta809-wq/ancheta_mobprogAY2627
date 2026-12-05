import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';

// Opens when a notification is pressed
class NotificationDetailScreen extends StatelessWidget {
  const NotificationDetailScreen({super.key, required this.item});

  final Map<String, String> item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notification',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: FB_LIGHT_PRIMARY,
      ),
      body: Container(
        color: Colors.white,
        width: ScreenUtil().screenWidth,
        child: Column(
          children: [
            CustomInformation(
              name: item['name']!,
              post: item['post']!,
              description: item['description']!,
              imageUrl: item['imageUrl'],
            ),
            const Divider(),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(15)),
              child: CustomText(
                text:
                    '${item['name']} ${item['description']} (post dated ${item['post']}).',
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
