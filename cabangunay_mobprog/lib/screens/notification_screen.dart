import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class _NotificationData {
  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final String date;
  final int numOfLikes;

  const _NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.imageUrl,
    this.date = 'December 14, 2026',
    this.numOfLikes = 120,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<_NotificationData> _notifications = const [
    _NotificationData(
      name: 'Stephen Curry',
      post: 'Range stays extended. Night night.',
      description: 'Posted a new game-day highlight photo.',
      imageUrl: 'assets/images/stephen.jpg',
      date: 'December 14, 2026',
      numOfLikes: 420,
    ),
    _NotificationData(
      name: 'LeBron James',
      post: 'Year 23 and still putting in the work every single morning.',
      description: 'Shared a new training update on the feed.',
      imageUrl: 'assets/images/lebron.jpg',
      date: 'December 13, 2026',
      numOfLikes: 385,
    ),
    _NotificationData(
      name: 'Devin Booker',
      post: 'Mid-range rhythm feels automatic tonight.',
      description: 'Posted a new status update.',
      imageUrl: 'assets/images/devin.jpg',
      date: 'December 12, 2026',
      numOfLikes: 210,
    ),
    _NotificationData(
      name: 'James Harden',
      post: 'Step-back threes and dimes all night long.',
      description: 'Shared a new postgame recap photo.',
      imageUrl: 'assets/images/james.jpg',
      date: 'December 11, 2026',
      numOfLikes: 194,
    ),
    _NotificationData(
      name: 'Anthony Edwards',
      post: 'High energy, big dunks, zero hesitation.',
      description: 'Posted a new dunk highlight on the feed.',
      imageUrl: 'assets/images/anthony.jpg',
      date: 'December 10, 2026',
      numOfLikes: 318,
    ),
    _NotificationData(
      name: 'Victor Wembanyama',
      post: 'Blocking shots at the rim and stretching the floor.',
      description: 'Shared a postgame stat update.',
      imageUrl: 'assets/images/victor.jpg',
      date: 'December 9, 2026',
      numOfLikes: 276,
    ),
    _NotificationData(
      name: 'Giannis Antetokounmpo',
      post: 'Run and dunk mode activated. Keep pushing!',
      description: 'Posted a new workout and game photo.',
      imageUrl: 'assets/images/giannis.jpg',
      date: 'December 8, 2026',
      numOfLikes: 342,
    ),
    _NotificationData(
      name: 'Luka Doncic',
      post: 'Controlling the pace and reading every defense.',
      description: 'Shared a new post on the NewsFeed.',
      imageUrl: 'assets/images/luka.jpg',
      date: 'December 7, 2026',
      numOfLikes: 289,
    ),
    _NotificationData(
      name: 'Shai Gilgeous-Alexander',
      post: 'Smooth pull-ups and steady poise in crunch time.',
      description: 'Posted a new clutch-time photo.',
      imageUrl: 'assets/images/shai.jpg',
      date: 'December 6, 2026',
      numOfLikes: 235,
    ),
    _NotificationData(
      name: 'Nikola Jokic',
      post: 'Triple-double mindset—find the open man every time.',
      description: 'Shared a new postgame thought.',
      imageUrl: 'assets/images/nikola.jpg',
      date: 'December 5, 2026',
      numOfLikes: 264,
    ),
    _NotificationData(
      name: 'Stephen Curry',
      post: 'Logo Three Practice',
      description: 'Liked your reaction to his post.',
      imageUrl: 'assets/images/stephen.jpg',
      date: 'December 4, 2026',
      numOfLikes: 150,
    ),
    _NotificationData(
      name: 'LeBron James',
      post: 'Chasedown Block Replay',
      description: 'Commented: "Appreciate the support!"',
      imageUrl: 'assets/images/lebron.jpg',
      date: 'December 3, 2026',
      numOfLikes: 178,
    ),
    _NotificationData(
      name: 'Devin Booker',
      post: '70-Point Throwback',
      description: 'Reacted to your comment on his post.',
      imageUrl: 'assets/images/devin.jpg',
      date: 'December 2, 2026',
      numOfLikes: 142,
    ),
    _NotificationData(
      name: 'James Harden',
      post: 'Double-Double Streak',
      description: 'Mentioned you in a postgame thread.',
      imageUrl: 'assets/images/james.jpg',
      date: 'December 1, 2026',
      numOfLikes: 130,
    ),
    _NotificationData(
      name: 'Anthony Edwards',
      post: 'Poster Dunk Clip',
      description: 'Liked your comment on his highlight.',
      imageUrl: 'assets/images/anthony.jpg',
      date: 'November 30, 2026',
      numOfLikes: 165,
    ),
    _NotificationData(
      name: 'Victor Wembanyama',
      post: '5x5 Stat Line Watch',
      description: 'Shared a new defensive highlight.',
      imageUrl: 'assets/images/victor.jpg',
      date: 'November 29, 2026',
      numOfLikes: 184,
    ),
    _NotificationData(
      name: 'Giannis Antetokounmpo',
      post: 'Eurostep Transition',
      description: 'Reacted to your comment on the feed.',
      imageUrl: 'assets/images/giannis.jpg',
      date: 'November 28, 2026',
      numOfLikes: 191,
    ),
    _NotificationData(
      name: 'Luka Doncic',
      post: 'Step-Back Game Winner',
      description: 'Liked your reaction on his latest post.',
      imageUrl: 'assets/images/luka.jpg',
      date: 'November 27, 2026',
      numOfLikes: 173,
    ),
    _NotificationData(
      name: 'Shai Gilgeous-Alexander',
      post: '30-Point Streak',
      description: 'Commented on a shared NBA highlight.',
      imageUrl: 'assets/images/shai.jpg',
      date: 'November 26, 2026',
      numOfLikes: 158,
    ),
    _NotificationData(
      name: 'Nikola Jokic',
      post: 'No-Look Touch Pass',
      description: 'Reacted to your comment on his post.',
      imageUrl: 'assets/images/nikola.jpg',
      date: 'November 25, 2026',
      numOfLikes: 169,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item.name,
            post: item.post,
            description: item.description,
            imageUrl: item.imageUrl,
            date: item.date,
            numOfLikes: item.numOfLikes,
          );
        },
        separatorBuilder: (context, index) => const Divider(height: 1),
      ),
    );
  }
}