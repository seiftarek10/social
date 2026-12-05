import 'package:flutter/material.dart';
import 'package:social_media/app_colors.dart';
import 'package:social_media/models/post_model.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key, required this.postModel});
  final PostModel postModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.iconBackground,
                child: Icon(Icons.person),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'User ${postModel.userId}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text('Community Member'),
                ],
              ),
            ],
          ),
          SizedBox(height: 24),
          Text(
            postModel.title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(postModel.body),

          SizedBox(height: 16),
          Row(
            children: List.generate(3, (index) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: AppColors.iconBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(postModel.tags[index]),
              );
            }),
          ),

          Divider(height: 50),

          Row(
            children: [
              Icon(Icons.mode_comment_outlined),
              Spacer(),
              Text('Views ${postModel.views}'),
              SizedBox(width: 6),
              Icon(Icons.visibility),
              Spacer(),
              Text(postModel.reaction.likes.toString()),
              SizedBox(width: 6),
              Icon(Icons.favorite_border_outlined, color: AppColors.like),
            ],
          ),
        ],
      ),
    );
  }
}
