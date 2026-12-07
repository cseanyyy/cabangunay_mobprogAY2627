import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;
  int _followerCount = 777;
  final int _followingCount = 69;

  void _toggleFollow() {
    setState(() {
      if (_isFollowing) {
        _followerCount--;
        _isFollowing = false;
      } else {
        _followerCount++;
        _isFollowing = true;
      }
    });
  }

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
                    height: 190.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/doom_wp.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -48.h,
                    left: 20.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 48,
                          backgroundColor: FB_SECONDARY,
                          backgroundImage:
                              AssetImage('assets/images/jane.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: FB_PRIMARY,
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: FB_TEXT_COLOR_WHITE,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 54.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Csean Cabangunay',
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                      color: FB_DARK_PRIMARY,
                      fontFamily: 'sans-serif',
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        CustomText(
                          text: '$_followerCount',
                          fontSize: 14.sp,
                          color: FB_DARK_PRIMARY,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'sans-serif',
                        ),
                        SizedBox(width: 6.w),
                        CustomText(
                          text: 'followers',
                          fontSize: 14.sp,
                          color: Colors.grey.shade700,
                          fontFamily: 'sans-serif',
                        ),
                        SizedBox(width: 8.w),
                        Icon(
                          Icons.circle,
                          size: 5.sp,
                          color: Colors.grey.shade600,
                        ),
                        SizedBox(width: 8.w),
                        CustomText(
                          text: '$_followingCount',
                          fontSize: 14.sp,
                          color: FB_DARK_PRIMARY,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'sans-serif',
                        ),
                        SizedBox(width: 6.w),
                        CustomText(
                          text: 'following',
                          fontSize: 14.sp,
                          color: Colors.grey.shade700,
                          fontFamily: 'sans-serif',
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: _isFollowing ? 'Following' : 'Follow',
                          buttonType: _isFollowing ? 'outlined' : 'elevated',
                          fontColor:
                              _isFollowing ? FB_PRIMARY : FB_DARK_PRIMARY,
                          outlineColor: FB_PRIMARY,
                          onPressed: _toggleFollow,
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          fontColor: FB_DARK_PRIMARY,
                          outlineColor: FB_SECONDARY,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              TabBar(
                indicatorColor: FB_PRIMARY,
                labelColor: FB_PRIMARY,
                unselectedLabelColor: Colors.grey.shade700,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: 14.sp,
                      color: FB_DARK_PRIMARY,
                      fontFamily: 'sans-serif',
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: 14.sp,
                      color: FB_DARK_PRIMARY,
                      fontFamily: 'sans-serif',
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: 14.sp,
                      color: FB_DARK_PRIMARY,
                      fontFamily: 'sans-serif',
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2450.h,
                child: TabBarView(
                  children: [
                    _postsTab(),
                    _aboutTab(),
                    _photosTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _postsTab() {
    return Column(
      children: const [
        PostCard(
          userName: 'Csean Cabangunay',
          postContent:
              '24 PTS, 12 REB, 5 AST—all-around work on both ends to walk away with Best Player of the Game.',
          numOfLikes: 148,
          date: 'December 7',
          hasImage: true,
          profileImageUrl: 'assets/images/jane.jpg',
          imageUrl: 'assets/images/photo1.jpg',
        ),
        PostCard(
          userName: 'Csean Cabangunay',
          postContent:
              'Wave everybody out, clear the floor, and call the iso. When the spotlight\'s on, I\'m taking the matchup.',
          numOfLikes: 112,
          date: 'December 5',
          hasImage: true,
          profileImageUrl: 'assets/images/jane.jpg',
          imageUrl: 'assets/images/photo2.jpg',
        ),
        PostCard(
          userName: 'Csean Cabangunay',
          postContent:
              'First championship trophy in hand. Every late night on the court and every tough possession led right here.',
          numOfLikes: 215,
          date: 'December 2',
          hasImage: true,
          profileImageUrl: 'assets/images/jane.jpg',
          imageUrl: 'assets/images/photo3.jpg',
        ),
      ],
    );
  }

  Widget _aboutTab() {
    return Column(
      children: [
        CustomInformation(
          name: 'School',
          post: 'BSIT-MWA at National University Manila',
          description: 'College of Computing and Information Technologies',
          icon: Icon(
            Icons.school,
            size: 32.sp,
            color: FB_PRIMARY,
          ),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Location',
          post: 'Pasig City',
          description: 'Metro Manila, Philippines',
          icon: Icon(
            Icons.location_on,
            size: 32.sp,
            color: FB_PRIMARY,
          ),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Instagram',
          post: '@wyd.csean',
          description: 'Social handle',
          icon: Icon(
            Icons.camera_alt,
            size: 32.sp,
            color: FB_PRIMARY,
          ),
        ),
      ],
    );
  }

  Widget _photosTab() {
    final List<String> photoAssets = [
      'assets/images/photo1.jpg',
      'assets/images/photo2.jpg',
      'assets/images/photo3.jpg',
    ];

    return GridView.count(
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: photoAssets.map((path) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Container(
            color: FB_DARK_PRIMARY,
            child: Image.asset(
              path,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                );
              },
            ),
          ),
        );
      }).toList(),
    );
  }
}