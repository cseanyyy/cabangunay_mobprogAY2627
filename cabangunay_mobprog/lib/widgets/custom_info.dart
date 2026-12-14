import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? profileImageUrl;
  final String date;
  final int numOfLikes;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.profileImageUrl,
    this.date = 'December 2026',
    this.numOfLikes = 0,
    this.atProfile = false,
  });

  bool _isNetworkPath(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  ImageProvider? _resolveImageProvider(String? rawPath) {
    if (rawPath == null || rawPath.trim().isEmpty) return null;
    final path = rawPath.trim();
    if (_isNetworkPath(path)) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? imageProvider = _resolveImageProvider(imageUrl);

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfile) {
            debugPrint('Viewing profile item: $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl ?? '',
                  profileImageUrl: profileImageUrl ?? imageUrl ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: FB_SECONDARY,
              backgroundImage: imageProvider,
              onBackgroundImageError:
                  imageProvider != null ? (_, __) {} : null,
              child: imageProvider == null
                  ? Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(30),
                      color: FB_TEXT_COLOR_WHITE,
                    )
                  : null,
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'sans-serif',
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                    fontFamily: 'sans-serif',
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                    fontFamily: 'sans-serif',
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
                    fontFamily: 'sans-serif',
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}