import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

// ignore: must_be_immutable
class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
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

  ImageProvider _resolveImage(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: 20.sp,
          color: Colors.black,
          fontFamily: 'sans-serif',
        ),
      ),
      body: Container(
        color: Colors.white,
        height: 1.sh,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              widget.imageUrl.isEmpty
                  ? SizedBox(height: 0.h)
                  : Image(
                      image: _resolveImage(widget.imageUrl),
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    widget.profileImageUrl.isEmpty
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: 25.r,
                            backgroundImage:
                                _resolveImage(widget.profileImageUrl),
                          ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: 20.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'sans-serif',
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: 15.sp,
                                color: Colors.grey,
                                fontFamily: 'sans-serif',
                              ),
                              SizedBox(width: 4.w),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: 16.sp,
                              ),
                              const Spacer(),
                              const Icon(Icons.more_horiz),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontFamily: 'sans-serif',
                ),
              ),
              SizedBox(height: 30.h),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                      ),
                      label: CustomText(
                        text: _likes == 0 ? 'Like' : '$_likes',
                        fontSize: 12.sp,
                        color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                        fontFamily: 'sans-serif',
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: 12.sp,
                        color: FB_DARK_PRIMARY,
                        fontFamily: 'sans-serif',
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.redo,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: 12.sp,
                        color: FB_DARK_PRIMARY,
                        fontFamily: 'sans-serif',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}