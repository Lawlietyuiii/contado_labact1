import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One post (formerly NewsFeedCard). It is used in the newsfeed AND in the
// Posts tab of the profile (Lab 3A, Enhancement 3: reuse).
// imageUrl and profileImageUrl accept an asset path or a network URL.
// When a value is null or empty, a fallback is shown instead.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.comments = 0,
    this.shares = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.onLike,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String? profileImageUrl;
  final VoidCallback? onLike;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                buildAvatar(profileImageUrl, radius: 20.r),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: postContent),
            SizedBox(height: 10.h),
            // Post image: asset or network, only when the post has one.
            if (hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: buildImage(
                  imageUrl,
                  width: double.infinity,
                  height: 300.h,
                  fallback: Container(
                    width: double.infinity,
                    height: 200.h,
                    color: AppColors.lightGrey,
                    alignment: Alignment.center,
                    child: const CustomText(
                      text: 'Post image',
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ),
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$numOfLikes'),
                const Spacer(),
                CustomText(
                  text: '$comments Comments   $shares Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onTap: onLike ?? () {},
                ),
                _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: AppColors.grey, size: 20),
          SizedBox(width: 6.w),
          CustomText(text: label, color: AppColors.grey),
        ],
      ),
    );
  }
}
