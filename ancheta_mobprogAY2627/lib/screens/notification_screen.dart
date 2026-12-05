import '../widgets/custom_info.dart';
import 'notification_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications (dynamic values: name, post date, description)
  final List<Map<String, String>> notifications = [
    {'name': 'Maria Santos', 'imageUrl': 'assets/images/maria.png', 'post': 'October 11', 'description': 'liked your post'},
    {'name': 'Juan Dela Cruz', 'imageUrl': 'assets/images/ranz.png', 'post': 'October 12', 'description': 'commented on your post'},
    {'name': 'Ana Reyes', 'imageUrl': 'https://picsum.photos/id/1027/200/200', 'post': 'October 14', 'description': 'shared your post'},
    {'name': 'Carlo Mendoza', 'imageUrl': 'https://picsum.photos/id/1005/200/200', 'post': 'October 15', 'description': 'liked your photo'},
    {'name': 'Bea Villanueva', 'imageUrl': 'assets/images/bea.png', 'post': 'October 18', 'description': 'tagged you in a post'},
    {'name': 'Miguel Torres', 'post': 'October 20', 'description': 'commented on your photo'},
    {'name': 'Sofia Ramos', 'imageUrl': 'assets/images/niana.png', 'post': 'October 22', 'description': 'liked your comment'},
    {'name': 'Paolo Garcia', 'imageUrl': 'assets/images/arvin.png', 'post': 'October 25', 'description': 'shared your photo'},
    {'name': 'Yvoneski', 'imageUrl': 'assets/images/yc.png', 'post': 'October 28', 'description': 'liked your post'},
    {'name': 'Rafael Cruz', 'imageUrl': 'assets/images/rafael.png', 'post': 'November 1', 'description': 'mentioned you in a comment'},
    {'name': 'Isabel Lopez', 'imageUrl': 'assets/images/isabel.png', 'post': 'November 3', 'description': 'liked your post'},
    {'name': 'Daniel Flores', 'imageUrl': 'assets/images/daniel.png', 'post': 'November 5', 'description': 'commented on your post'},
    {'name': 'Camille Bautista', 'imageUrl': 'assets/images/camille.png', 'post': 'November 8', 'description': 'shared your post'},
    {'name': 'Gabriel Aquino', 'imageUrl': 'assets/images/gabriel.png', 'post': 'November 10', 'description': 'liked your photo'},
    {'name': 'Nicole Castillo', 'imageUrl': 'assets/images/nicole.png', 'post': 'November 13', 'description': 'tagged you in a photo'},
    {'name': 'Joshua Pascual', 'imageUrl': 'assets/images/joshua.png', 'post': 'November 16', 'description': 'liked your comment'},
    {'name': 'Angela Domingo', 'imageUrl': 'assets/images/angela.png', 'post': 'November 19', 'description': 'commented on your photo'},
    {'name': 'Mark Soriano', 'imageUrl': 'assets/images/mark.png', 'post': 'November 22', 'description': 'liked your post'},
    {'name': 'Trisha Valdez', 'imageUrl': 'assets/images/trisha.png', 'post': 'November 25', 'description': 'shared your photo'},
    {'name': 'Lance Ocampo', 'imageUrl': 'assets/images/lance.png', 'post': 'November 28', 'description': 'mentioned you in a post'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Column(
            children: [
              CustomInformation(
                name: item['name']!,
                post: item['post']!,
                description: item['description']!,
                imageUrl: item['imageUrl'],
                // pressing a notification opens it
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotificationDetailScreen(item: item),
                    ),
                  );
                },
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
