
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Adrielle Agbayani',
          postContent: 'Test Post',
          numOfLikes: 300,
          numOfComments: 25,
          date: 'November 27',
          hasImage: true,
          profileImagePath: 'assets/images/image_1.jpg',
          imagePath: 'assets/images/post_1.jpg',
        ),

        NewsFeedCard(
          userName: 'Samantha Lukban',
          postContent: 'Hello World!',
          numOfLikes: 540,
          numOfComments: 48,
          date: 'November 27',
          hasImage: true,
          profileImagePath: 'assets/images/image_2.jpg',
          imagePath: 'assets/images/post_2.jpg',

        ),

        NewsFeedCard(
          userName: 'Cyrus Valdez',
          postContent: 'Having a great day!',
          numOfLikes: 125,
          numOfComments: 18,
          date: 'November 26',
          profileImagePath: 'assets/images/image_3.jpg'
        ),

        NewsFeedCard(
          userName: 'Rouge Lavarias',
          postContent: 'Another memorable moment!',
          numOfLikes: 210,
          numOfComments: 32,
          date: 'November 26',
          profileImagePath: 'assets/images/image_5.jpg'
        ),

        NewsFeedCard(
          userName: 'Angelique Tenoso',
          postContent: 'Good memories with good people.',
          numOfLikes: 185,
          numOfComments: 21,
          date: 'November 25',
          profileImagePath: 'assets/images/image_4.jpg'
        ),

        NewsFeedCard(
          userName: 'Monnine Michaela Bautista',
          postContent: 'A little update!',
          numOfLikes: 96,
          numOfComments: 12,
          date: 'November 25',
        ),

        NewsFeedCard(
          userName: 'Thomas Guiller Cruz',
          postContent: 'Keep creating and keep going!',
          numOfLikes: 320,
          numOfComments: 40,
          date: 'November 24',
        ),

        NewsFeedCard(
          userName: 'Lloyd Aldous',
          postContent: 'What a wonderful experience!',
          numOfLikes: 150,
          numOfComments: 16,
          date: 'November 24',
        ),

        NewsFeedCard(
          userName: 'Juan Dela Cruz',
          postContent: 'Sharing some moments from today.',
          numOfLikes: 275,
          numOfComments: 35,
          date: 'November 23',
        ),

        NewsFeedCard(
          userName: 'Maripaz Monzon',
          postContent: 'Looking forward to more adventures!',
          numOfLikes: 430,
          numOfComments: 52,
          date: 'November 23',
        ),
      ],
    );
  }
}
