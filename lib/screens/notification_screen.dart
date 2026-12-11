import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {'name': 'Test', 'post': 'Post', 'description': 'Description'},
    {
      'name': 'Adrielle Agbayani',
      'post': 'Photo',
      'description': 'Shared a new photo',
    },
    {
      'name': 'Samantha Lukban',
      'post': 'Hello World!',
      'description': 'Posted something new',
    },
    {
      'name': 'Cyrus Valdez',
      'post': 'Status',
      'description': 'Shared a new post',
    },
    {
      'name': 'Rouge Lavarias',
      'post': 'Announcement',
      'description': 'Posted an announcement',
    },
    {
      'name': 'Angelique Tenoso',
      'post': 'Memories',
      'description': 'Shared a memory',
    },
    {
      'name': 'Wynona Ibarra',
      'post': 'Photo',
      'description': 'Uploaded a photo',
    },
    {
      'name': 'Thomas Guiller Cruz',
      'post': 'Update',
      'description': 'Posted an update',
    },
    {
      'name': 'Adrielle Agbayani',
      'post': 'Hello!',
      'description': 'Shared a new post',
    },
    {
      'name': 'Rouge Lavarias',
      'post': 'Event',
      'description': 'Posted about an event',
    },
    {
      'name': 'Juan Dela Cruz',
      'post': 'Photography',
      'description': 'Shared a new photo',
    },
    {
      'name': 'Monnine Michaela Bautista',
      'post': 'Campus Life',
      'description': 'Posted something new',
    },
    {
      'name': 'Thomas Guiller Cruz',
      'post': 'Memories',
      'description': 'Shared a memory',
    },
    {'name': 'Casey', 'post': 'Update', 'description': 'Posted an update'},
    {
      'name': 'Adrielle Agbayani',
      'post': 'Hello World!',
      'description': 'Shared a new post',
    },
    {
      'name': 'Samantha Lukban',
      'post': 'Photo',
      'description': 'Uploaded a photo',
    },
    {
      'name': 'Cyrus Valdez',
      'post': 'Announcement',
      'description': 'Posted an announcement',
    },
    {
      'name': 'Angelique Tenoso',
      'post': 'Status',
      'description': 'Shared a new post',
    },
    {
      'name': 'Adrielle Agbayani',
      'post': 'Photography',
      'description': 'Uploaded a photo',
    },
    {
      'name': 'Maripaz Monzon',
      'post': 'Update',
      'description': 'Posted something new',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_BACKGROUND,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) {
          return const Divider(
            height: 1,
            thickness: 0.5,
            color: FB_SECONDARY,
          );
        },
        itemBuilder: (context, index) {
          return CustomInfo(
            name: notifications[index]['name']!,
            post: notifications[index]['post']!,
            description: notifications[index]['description']!,
          );
        },
      ),
    );
  }
}
