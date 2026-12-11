import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
 
const _profileName = 'Adrielle Agbayani';
const _profileBio = 'Student at National University';
const _profileLocation = 'Manila City, Philippines';
const _profileBirthday = 'December 25, 2003';
const _profileFollowers = 500000;
const _profileFollowing = 1;
const _profileCover = 'assets/images/post_1.jpg';
const _profileAvatar = 'assets/images/image_1.jpg';
const _profilePhotos = [
  'assets/images/post_1.jpg',
  'assets/images/post_2.jpg',
  'assets/images/image_1.jpg',
  'assets/images/image_2.jpg',
  'assets/images/image_3.jpg',
  'assets/images/image_4.jpg',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;
 
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _buildProfileHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _ProfileTabBarDelegate(
              child: Container(
                color: FB_SURFACE,
                child: TabBar(
                  labelColor: FB_PRIMARY,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: FB_PRIMARY,
                  indicatorWeight: 3,
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          children: [
            _buildPostsTab(),
            _buildAboutTab(),
            _buildPhotosTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final coverHeight = (constraints.maxWidth * 0.42).clamp(150.0, 210.0);
        final avatarRadius = (constraints.maxWidth * 0.12).clamp(40.0, 48.0);

        return Container(
          color: FB_SURFACE,
          child: Column(
            children: [
              SizedBox(
                height: coverHeight,
                width: double.infinity,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: coverHeight,
                      child: Image.asset(
                        _profileCover,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            Container(color: Colors.grey[300]),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: avatarRadius,
                          backgroundColor: Colors.grey.shade200,
                          child: ClipOval(
                            child: SizedBox(
                              width: avatarRadius * 2,
                              height: avatarRadius * 2,
                              child: Image.asset(
                                _profileAvatar,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => const Icon(
                                  Icons.person,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: Material(
                            color: FB_PRIMARY,
                            shape: const CircleBorder(),
                            child: IconButton(
                              tooltip: 'Change profile picture',
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Change profile picture tapped',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.camera_alt,
                                color: FB_SURFACE,
                              ),
                              iconSize: 18.sp,
                              constraints: const BoxConstraints(
                                minWidth: 34,
                                minHeight: 34,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CustomButton(
                            buttonName:
                                _isFollowing ? 'Following' : 'Follow',
                            onPressed: () {
                              setState(() {
                                _isFollowing = !_isFollowing;
                              });
                            },
                            buttonType: CustomButtonType.elevated,
                            buttonColor: FB_PRIMARY,
                            fontColor: FB_TEXT,
                          ),
                          SizedBox(width: 8.w),
                          CustomButton(
                            buttonName: 'Message',
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Message button tapped'),
                                ),
                              );
                            },
                            buttonType: CustomButtonType.outlined,
                            outlineColor: FB_PRIMARY,
                            fontColor: FB_PRIMARY,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: _profileName,
                        fontSize: 21.sp,
                        color: FB_TEXT,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 5.h),
                      CustomText(
                        text: _profileBio,
                        fontSize: 12.sp,
                        color: Colors.grey.shade700,
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          _buildCount(_profileFollowers, 'Followers'),
                          SizedBox(width: 30.w),
                          _buildCount(_profileFollowing, 'Following'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
            ],
          ),
        );
      },
    );
  }
 
 
  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
 
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
 
    return count.toString();
  }
 
  Widget _buildCount(int count, String label) {
    return Column(
      children: [
        CustomText(
          text: _formatCount(count),
          fontSize: 15.sp,
          color: FB_TEXT,
          fontWeight: FontWeight.bold,
        ),
 
        CustomText(
          text: label,
          fontSize: 11.sp,
          color: Colors.grey.shade600,
        ),
      ],
    );
  }
 
 
  Widget _buildPostsTab() {
    return ListView.builder(
      padding: EdgeInsets.only(top: 5.h),
      itemCount: 2,
      itemBuilder: (context, index) {
        final posts = const [
          (
            content: 'Test Post',
            date: 'November 27',
            likes: 300,
            comments: 25,
            image: 'assets/images/post_1.jpg',
          ),
          (
            content: 'Hello World!',
            date: 'November 27',
            likes: 540,
            comments: 48,
            image: 'assets/images/post_2.jpg',
          ),
        ];
        final post = posts[index];
 
        return PostCard(
          userName: _profileName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          numOfComments: post.comments,
          hasImage: true,
          imagePath: post.image,
          profileImagePath: _profileAvatar,
        );
      },
    );
  }
 
 
  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(15.w),
      children: [
        CustomText(
          text: 'About Me',
          fontSize: 18.sp,
          color: FB_TEXT,
          fontWeight: FontWeight.bold,
        ),
 
        SizedBox(height: 12.h),
 
        Card(
          elevation: 1,
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              children: const [
                (
                  icon: Icons.person_outline,
                  title: 'Name',
                  description: _profileName,
                ),
                (
                  icon: Icons.info_outline,
                  title: 'Bio',
                  description: _profileBio,
                ),
                  (
                  icon: Icons.location_on_outlined,
                  title: 'Location',
                  description: _profileLocation,
                ),
                       (
                  icon: Icons.cake_outlined,
                  title: 'Birthday',
                  description: _profileBirthday,
                ),
              ].map((item) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        item.icon,
                        color: FB_PRIMARY,
                        size: 24.sp,
                      ),
 
                      SizedBox(width: 12.w),
 
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: item.title,
                              fontSize: 14.sp,
                              color: FB_TEXT,
                              fontWeight: FontWeight.bold,
                            ),
 
                            SizedBox(height: 4.h),
 
                            CustomText(
                              text: item.description,
                              fontSize: 12.sp,
                              color: Colors.grey.shade700,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
 
 
  Widget _buildPhotosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(5.w),
      itemCount: _profilePhotos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.h,
      ),
      itemBuilder: (context, index) {
        final image = _profilePhotos[index];
 
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: Colors.grey[300]),
          ),
        );
      },
    );
  }
}

class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _ProfileTabBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _ProfileTabBarDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}