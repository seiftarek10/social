import 'package:flutter/material.dart';
import 'package:social_media/view/screens/posts_screen.dart';

class SocialMedia extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PostsScreen(), theme: ThemeData.dark());
  }
}
