import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });
  final String? avatarImage;
  final String name, post, description, date, imageUrl;
  final Icon icon;
  final int numOfLikes;
  final bool atProfiles;

  @override
  Widget build(BuildContext context) {
    final ImageProvider? avatar = avatarImage == null || avatarImage!.isEmpty
        ? null
        : avatarImage!.startsWith('assets/')
        ? AssetImage(avatarImage!)
        : NetworkImage(avatarImage!);
    return Padding(
      padding: EdgeInsets.all(15.sp),
      child: InkWell(
        onTap: () {
          if (atProfiles) {
            debugPrint('Navigating to profile of $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(
                  userName: name,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 25.sp,
              child: avatar == null
                  ? icon
                  : ClipOval(
                      child: Image(
                        image: avatar,
                        width: 50.sp,
                        height: 50.sp,
                        fit: BoxFit.cover,
                        errorBuilder: (_, error, stackTrace) => icon,
                      ),
                    ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 20.sp,
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: 13.sp,
                    color: fbDarkPrimary,
                  ),
                  CustomText(
                    text: description,
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                    fontStyle: FontStyle.italic,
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
