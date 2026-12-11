import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  
  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'Maria Santos',
      'post': 'October 11',
      'description': 'liked your post',
      'postContent': 'Just finished my morning run!',
      'date': 'October 11, 2026',
      'numOfLikes': 12,
      'profileImageUrl': 'assets/images/maria.png',
      'imageUrl': 'assets/images/mariarun.jpg',
    },
    {
      'name': 'Juan Dela Cruz',
      'post': 'October 12',
      'description': 'commented on your post',
      'postContent': 'Coffee first before coding.',
      'date': 'October 12, 2026',
      'numOfLikes': 5,
      'profileImageUrl': 'assets/images/ranz.png',
      'imageUrl': 'assets/images/coffee.png',
    },
    {
      'name': 'Ana Reyes',
      'post': 'October 14',
      'description': 'shared your post',
      'postContent': 'kaganda naman dito!',
      'date': 'October 14, 2026',
      'numOfLikes': 48,
      'profileImageUrl': 'https://picsum.photos/id/1027/200/200',
      'imageUrl': 'https://picsum.photos/id/237/600/400',
    },
    {
      'name': 'Carlo Mendoza',
      'post': 'October 15',
      'description': 'liked your photo',
      'postContent': 'Night owl mode on.',
      'date': 'October 15, 2026',
      'numOfLikes': 20,
      'profileImageUrl': 'https://picsum.photos/id/1005/200/200',
      'imageUrl': 'assets/images/owl.jpg',
    },
    {
      'name': 'Bea Villanueva',
      'post': 'October 18',
      'description': 'tagged you in a post',
      'postContent': 'Weekend vibes at the park.',
      'date': 'October 18, 2026',
      'numOfLikes': 9,
      'profileImageUrl': 'assets/images/bea.png',
      'imageUrl': 'assets/images/korea.png',
    },
    {
      'name': 'Miguel Torres',
      'post': 'October 20',
      'description': 'commented on your photo',
      'postContent': 'Finally finished our mobile programming lab!',
      'date': 'October 20, 2026',
      'numOfLikes': 31,
      'profileImageUrl': 'assets/images/miguel.png',
    },
    {
      'name': 'Sofia Ramos',
      'post': 'October 22',
      'description': 'liked your comment',
      'postContent': 'Late night study session.',
      'date': 'October 22, 2026',
      'numOfLikes': 17,
      'profileImageUrl': 'assets/images/niana.png',
      'imageUrl': 'assets/images/nightowl.png',
    },
    {
      'name': 'Paolo Garcia',
      'post': 'October 25',
      'description': 'shared your photo',
      'postContent': 'Sunset after class.',
      'date': 'October 25, 2026',
      'numOfLikes': 64,
      'profileImageUrl': 'assets/images/arvin.png',
      'imageUrl': 'assets/images/korea.png',
    },
    {
      'name': 'Kyla Navarro',
      'post': 'October 28',
      'description': 'liked your post',
      'postContent': 'Happy birthday to my best friend!',
      'date': 'October 28, 2026',
      'numOfLikes': 3,
      'profileImageUrl': '',
    },
    {
      'name': 'Rafael Cruz',
      'post': 'November 1',
      'description': 'mentioned you in a comment',
      'postContent': 'Thanks for the help in our group project!',
      'date': 'November 1, 2026',
      'numOfLikes': 26,
      'profileImageUrl': 'assets/images/rafael.png',
    },
    {
      'name': 'Isabel Lopez',
      'post': 'November 3',
      'description': 'liked your post',
      'postContent': 'Kicking off the holiday season!',
      'date': 'November 3, 2026',
      'numOfLikes': 41,
      'profileImageUrl': 'assets/images/isabel.png',
    },
    {
      'name': 'Daniel Flores',
      'post': 'November 5',
      'description': 'commented on your post',
      'postContent': 'Road trip with the barkada.',
      'date': 'November 5, 2026',
      'numOfLikes': 8,
      'profileImageUrl': 'assets/images/daniel.png',
    },
    {
      'name': 'Camille Bautista',
      'post': 'November 8',
      'description': 'shared your post',
      'postContent': 'Finals week is coming. Good luck, everyone!',
      'date': 'November 8, 2026',
      'numOfLikes': 55,
      'profileImageUrl': 'assets/images/camille.png',
    },
    {
      'name': 'Gabriel Aquino',
      'post': 'November 10',
      'description': 'liked your photo',
      'postContent': 'Lunch break with the squad.',
      'date': 'November 10, 2026',
      'numOfLikes': 13,
      'profileImageUrl': 'assets/images/gabriel.png',
      'imageUrl': 'assets/images/gabriel.png',
    },
    {
      'name': 'Nicole Castillo',
      'post': 'November 13',
      'description': 'tagged you in a photo',
      'postContent': 'Fun day at the campus fair.',
      'date': 'November 13, 2026',
      'numOfLikes': 37,
      'profileImageUrl': 'assets/images/nicole.png',
      'imageUrl': 'assets/images/nicole.png',
    },
    {
      'name': 'Joshua Pascual',
      'post': 'November 16',
      'description': 'liked your comment',
      'postContent': 'Great job on the presentation!',
      'date': 'November 16, 2026',
      'numOfLikes': 22,
      'profileImageUrl': 'assets/images/joshua.png',
    },
    {
      'name': 'Angela Domingo',
      'post': 'November 19',
      'description': 'commented on your photo',
      'postContent': 'Rainy day, perfect for coding.',
      'date': 'November 19, 2026',
      'numOfLikes': 70,
      'profileImageUrl': 'assets/images/angela.png',
    },
    {
      'name': 'Mark Soriano',
      'post': 'November 22',
      'description': 'liked your post',
      'postContent': 'Weekend getaway.',
      'date': 'November 22, 2026',
      'numOfLikes': 15,
      'profileImageUrl': 'assets/images/mark.png',
    },
    {
      'name': 'Trisha Valdez',
      'post': 'November 25',
      'description': 'shared your photo',
      'postContent': 'Practice makes progress.',
      'date': 'November 25, 2026',
      'numOfLikes': 6,
      'profileImageUrl': 'assets/images/trisha.png',
    },
    {
      'name': 'Yvoneski',
      'post': 'November 28',
      'description': 'mentioned you in a post',
      'postContent': 'Hello!',
      'date': 'November 28, 2026',
      'numOfLikes': 29,
      'profileImageUrl': 'assets/images/yc.png',
    },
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
                name: item['name'] as String,
                post: item['post'] as String,
                description: item['description'] as String,
                postContent: (item['postContent'] as String?) ?? '',
                date: item['date'] as String,
                numOfLikes: item['numOfLikes'] as int,
                imageUrl: (item['imageUrl'] as String?) ?? '',
                profileImageUrl: (item['profileImageUrl'] as String?) ?? '',
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
