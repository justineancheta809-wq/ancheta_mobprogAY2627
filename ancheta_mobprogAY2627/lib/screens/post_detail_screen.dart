import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

// Opens when a post in the newsfeed is pressed
class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({super.key, required this.post});

  final PostCard post;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Post',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: FB_LIGHT_PRIMARY,
      ),
      body: SingleChildScrollView(child: post),
    );
  }
}
