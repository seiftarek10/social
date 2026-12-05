import 'package:flutter/material.dart';
import 'package:social_media/app_colors.dart';
import 'package:social_media/models/post_model.dart';
import 'package:social_media/services/http_service.dart';
import 'package:social_media/view/widgets/post_screen_app_bar.dart';
import 'package:social_media/view/widgets/post_widget.dart';

class PostsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final HttpService _httpService = HttpService();

  List<PostModel> postsData = [];

  Future<void> getAllPosts() async {
    final data = await _httpService.fetch(endPoint: 'posts');
    for (var item in data['posts']) {
      postsData.add(PostModel.fromJson(item));
    }
   
    setState(() {});
  }

  @override
  void initState() {
    getAllPosts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PostScreenAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24),
            Text(
              'Latest Posts',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return Divider(thickness: 4, height: 50, color: Colors.white);
                },
                physics: const BouncingScrollPhysics(),
                itemCount: postsData.length,
                itemBuilder: (context, index) {
                  return PostWidget(
                   postModel: postsData[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
