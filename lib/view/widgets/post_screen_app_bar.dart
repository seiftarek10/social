
import 'package:flutter/material.dart';
import 'package:social_media/app_colors.dart';

class PostScreenAppBar extends StatelessWidget implements PreferredSizeWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      toolbarHeight: 100,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Socially',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
          ),
          Text('Your Daily Community'),
        ],
      ),
      actions: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.iconBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.search),
        ),
        SizedBox(width: 10),
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.iconBackground,
    
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.notifications),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100);
}
