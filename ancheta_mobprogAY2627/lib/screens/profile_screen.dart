import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Profile details
  final String profileName = 'Justine Marlon Ancheta';
  final String followers = '256';
  final String following = '180';
  final String coverUrl = 'assets/images/espana.png';
  final String profileUrl = 'assets/images/mane.png';

 
  final List<String> photos = [
    'assets/images/nationals.png',
    'assets/images/podium.png',
    'assets/images/pink2.png',
    'assets/images/sante.png',
    
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: Image(
                      image: imageProviderOf(coverUrl),
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[300],
                          child: ClipOval(
                            child: Image(
                              image: imageProviderOf(profileUrl),
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // wall posts using the PostCard widget
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: profileUrl,
          atProfile: true,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 120,
          date: 'October 12',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: profileUrl,
          atProfile: true,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 85,
          date: 'October 13',
          imageUrl: 'assets/images/owl.jpg',
          profileImageUrl: profileUrl,
          atProfile: true,
        ),
      ],
    );
  }

  // About tab using CustomInformation
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Name',
          post: profileName,
          description: 'Student',
          profileImageUrl: profileUrl,
          atProfile: true,
          date: '',
          numOfLikes: 0,
        ),
        CustomInformation(
          name: 'Studies',
          post: 'National University',
          description: 'College of Computing and Information Technologies',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
          atProfile: true,
          date: '',
          numOfLikes: 0,
        ),
        CustomInformation(
          name: 'Section',
          post: 'INF 241 - MWA',
          description: 'Mobile Programming',
          icon: Icon(Icons.class_, size: ScreenUtil().setSp(35)),
          atProfile: true,
          date: '',
          numOfLikes: 0,
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Mobile app development',
          description: 'Flutter',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
          atProfile: true,
          date: '',
          numOfLikes: 0,
        ),
      ],
    );
  }

  // Photos tab using GridView
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos
          .map(
            (photo) => ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image(
                image: imageProviderOf(photo),
                fit: BoxFit.cover,
              ),
            ),
          )
          .toList(),
    );
  }
}
