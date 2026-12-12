import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = const [
      {
        'name': 'Adrielle Agbayani',
        'content': 'Test Post',
        'likes': 300,
        'comments': 25,
        'image': 'assets/images/post_1.jpg',
      },
      {
        'name': 'Samantha Lukban',
        'content': 'Hello World!',
        'likes': 540,
        'comments': 48,
        'image': 'assets/images/post_2.jpg',
      },
      {
        'name': 'Cyrus Valdez',
        'content': 'Shared a new status',
        'likes': 125,
        'comments': 12,
      },
      {
        'name': 'Rouge Lavarias',
        'content': 'Posted an announcement',
        'likes': 220,
        'comments': 18,
      },
      {
        'name': 'Angelique Tenoso',
        'content': 'Shared a memory',
        'likes': 185,
        'comments': 21,
      },
      {
        'name': 'Wynona Ibarra',
        'content': 'Uploaded a photo',
        'likes': 410,
        'comments': 35,
        'image': 'assets/images/post_1.jpg',
      },
      {
        'name': 'Thomas Guiller Cruz',
        'content': 'Posted an update',
        'likes': 95,
        'comments': 9,
      },
      {
        'name': 'Juan Dela Cruz',
        'content': 'Shared a photography update',
        'likes': 275,
        'comments': 30,
        'image': 'assets/images/post_2.jpg',
      },
      {
        'name': 'Monnine Michaela Bautista',
        'content': 'Campus life feels amazing!',
        'likes': 360,
        'comments': 42,
      },
      {
        'name': 'Maripaz Monzon',
        'content': 'Posted something new',
        'likes': 150,
        'comments': 14,
      },
    ];
    final profileImagePaths = const [
      'assets/images/image_1.jpg',
      'assets/images/image_2.jpg',
      'assets/images/image_3.jpg',
      'assets/images/image_4.jpg',
      'assets/images/image_5.png',
      'assets/images/image_1.jpg',
      'assets/images/image_2.jpg',
      'assets/images/image_3.jpg',
      'assets/images/image_4.jpg',
      'assets/images/image_5.png',
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        final imagePath = post['image'] as String?;

        return PostCard(
          userName: post['name'] as String,
          postContent: post['content'] as String,
          numOfLikes: post['likes'] as int,
          numOfComments: post['comments'] as int,
          date: 'November 27',
          hasImage: imagePath != null,
          profileImagePath: profileImagePaths[index],
          imagePath: imagePath,
        );
      },
    );
  }
}
