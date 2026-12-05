import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_button.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });
  final String userName, postContent, date, imageUrl, profileImageUrl;
  final int numOfLikes;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? avatar = widget.profileImageUrl.isEmpty
        ? null
        : widget.profileImageUrl.startsWith('assets/')
        ? AssetImage(widget.profileImageUrl)
        : NetworkImage(widget.profileImageUrl);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.imageUrl.isNotEmpty)
                widget.imageUrl.startsWith('assets/')
                    ? Image.asset(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                      )
                    : Image.network(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                        errorBuilder: (_, error, stack) => const Padding(
                          padding: EdgeInsets.all(32),
                          child: Icon(Icons.broken_image_outlined),
                        ),
                      ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20.w,
                      backgroundImage: avatar,
                      child: avatar == null ? const Icon(Icons.person) : null,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: 15.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: CustomText(
                                  text: widget.date,
                                  fontSize: 15.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(width: 3.w),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: 18.sp,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              if (widget.postContent.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 15.h, 20.w, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: CustomText(
                      text: widget.postContent,
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                ),
              SizedBox(height: 15.h),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        icon: Icons.thumb_up_alt_outlined,
                        label: _likeCount == 0 ? 'Like' : _likeCount.toString(),
                        onPressed: () => setState(() => _likeCount++),
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        icon: Icons.comment,
                        label: 'Comment',
                        onPressed: () {},
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        icon: Icons.share,
                        label: 'Share',
                        onPressed: () {},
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
