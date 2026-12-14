import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? avatarPath;
  final String? postImagePath;
  final String? profileImageUrl;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.hasImage = false,
    this.avatarPath,
    this.postImagePath,
    this.profileImageUrl,
    this.imageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likes--;
        _isLiked = false;
      } else {
        _likes++;
        _isLiked = true;
      }
    });
  }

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

  Widget _buildPostMedia(String path) {
    if (_isNetworkPath(path)) {
      return Image.network(
        path,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        alignment: Alignment.topCenter,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 180.h,
            color: Colors.grey.shade200,
            alignment: Alignment.center,
            child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
          );
        },
      );
    }
    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.fitWidth,
      alignment: Alignment.topCenter,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 180.h,
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
        );
      },
    );
  }

  void _openDetailScreen(
    BuildContext context, {
    required String resolvedMedia,
    required String resolvedAvatar,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: _likes,
          imageUrl: resolvedMedia,
          profileImageUrl: resolvedAvatar,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? resolvedAvatar = (widget.profileImageUrl != null &&
            widget.profileImageUrl!.trim().isNotEmpty)
        ? widget.profileImageUrl!.trim()
        : (widget.avatarPath != null && widget.avatarPath!.trim().isNotEmpty)
            ? widget.avatarPath!.trim()
            : null;

    final String? candidateMedia = (widget.imageUrl != null &&
            widget.imageUrl!.trim().isNotEmpty)
        ? widget.imageUrl!.trim()
        : (widget.postImagePath != null &&
                widget.postImagePath!.trim().isNotEmpty)
            ? widget.postImagePath!.trim()
            : null;

    final bool shouldShowMedia =
        (widget.hasImage ||
                (widget.imageUrl != null &&
                    widget.imageUrl!.trim().isNotEmpty)) &&
            candidateMedia != null;

    final ImageProvider? avatarProvider = _resolveImageProvider(resolvedAvatar);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      elevation: 1.5,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => _openDetailScreen(
                context,
                resolvedMedia: shouldShowMedia ? candidateMedia : '',
                resolvedAvatar: resolvedAvatar ?? '',
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundColor: FB_SECONDARY,
                        backgroundImage: avatarProvider,
                        onBackgroundImageError:
                            avatarProvider != null ? (_, __) {} : null,
                        child: avatarProvider == null
                            ? const Icon(Icons.person,
                                color: FB_TEXT_COLOR_WHITE)
                            : null,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.userName,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: FB_DARK_PRIMARY,
                              fontFamily: 'sans-serif',
                            ),
                            CustomText(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'sans-serif',
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.more_horiz, color: Colors.grey.shade700),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  CustomText(
                    text: widget.postContent,
                    fontSize: 14.sp,
                    color: Colors.black87,
                    fontFamily: 'sans-serif',
                  ),
                  if (shouldShowMedia) ...[
                    SizedBox(height: 10.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: _buildPostMedia(candidateMedia),
                    ),
                  ],
                  SizedBox(height: 10.h),
                  CustomText(
                    text: '$_likes likes',
                    fontSize: 12.sp,
                    color: Colors.grey.shade700,
                    fontFamily: 'sans-serif',
                  ),
                ],
              ),
            ),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: 18.sp,
                    color: _isLiked ? FB_PRIMARY : Colors.grey.shade700,
                  ),
                  label: CustomText(
                    text: 'Like',
                    fontSize: 13.sp,
                    color: _isLiked ? FB_PRIMARY : Colors.grey.shade700,
                    fontFamily: 'sans-serif',
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.comment_outlined,
                    size: 18.sp,
                    color: Colors.grey.shade700,
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: 13.sp,
                    color: Colors.grey.shade700,
                    fontFamily: 'sans-serif',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}