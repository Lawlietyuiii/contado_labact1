import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import 'newsfeed_screen.dart' show Post;

// The profile screen: a cover photo, a profile picture, the name,
// followers and following, two buttons, and three tabs (Posts, About, Photos).
//
// Enhancement 1: the profile name is my name. Images accept asset paths or
//                network URLs and show a fallback when the value is empty.
// Enhancement 2: custom number of followers and following.
// Enhancement 3: the Posts tab reuses PostCard (the old newsfeed card).
// Enhancement 4: the About tab uses CustomInformation rows.
// Enhancement 5: the Photos tab uses GridView.count.

// ---- My profile data (change these to your own) ----
const String _profileName = 'Dave Contado';
const String _followers = '1.2K';
const String _following = '350';
// Put your own cover image here. If the file is missing, a grey fallback shows.
const String _coverImage = 'assets/images/cover.jpg';
const String _profileImage = 'assets/images/dave.jpg';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Wall posts shown in the Posts tab. They reuse the Post model and PostCard.
  final List<Post> _wallPosts = [
    Post(
      authorName: _profileName,
      date: 'December 9',
      text: 'Kumusta! This is my first post on my profile.',
      likes: 25,
      comments: 4,
      shares: 1,
      profileImageUrl: _profileImage,
    ),
    Post(
      authorName: _profileName,
      date: 'December 5',
      text: 'Testing a network image in PostCard.',
      likes: 40,
      comments: 6,
      shares: 2,
      imageUrl: 'https://picsum.photos/id/237/600/400',
      profileImageUrl: _profileImage,
    ),
    Post(
      authorName: _profileName,
      date: 'November 23',
      text: 'Testing a local asset image in PostCard.',
      likes: 100,
      comments: 12,
      shares: 3,
      imageUrl: 'assets/images/post_image.jpg',
      profileImageUrl: _profileImage,
    ),
    // Empty values: no post image, and the avatar falls back to an icon.
    Post(
      authorName: _profileName,
      date: 'November 20',
      text: 'This post has no image and no profile picture (fallback test).',
      likes: 8,
      comments: 0,
      shares: 0,
      imageUrl: '',
      profileImageUrl: '',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _wallPosts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: AppColors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover photo with the profile picture on top of it.
              Stack(
                clipBehavior: Clip.none,
                children: [
                  buildImage(
                    _coverImage,
                    width: double.infinity,
                    height: 200.h,
                    fallback: Container(
                      width: double.infinity,
                      height: 200.h,
                      color: AppColors.lightGrey,
                    ),
                  ),
                  Positioned(
                    bottom: -50.h,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 55.r,
                          backgroundColor: AppColors.white,
                          child: buildAvatar(_profileImage, radius: 50.r),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15.r,
                            backgroundColor: AppColors.lightGrey,
                            child: Icon(
                              Icons.camera_alt,
                              size: 16.sp,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(60)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomText(
                      text: _profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    // Enhancement 2: followers and following.
                    Row(
                      children: [
                        const CustomText(
                          text: _followers,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        const CustomText(
                          text: 'followers',
                          color: AppColors.grey,
                          fontWeight: FontWeight.w300,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: AppColors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        const CustomText(
                          text: _following,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        const CustomText(
                          text: 'following',
                          color: AppColors.grey,
                          fontWeight: FontWeight.w300,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    // The same CustomButton, two types.
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: AppColors.facebookBlue,
                tabs: [
                  Tab(child: _tabLabel('Posts')),
                  Tab(child: _tabLabel('About')),
                  Tab(child: _tabLabel('Photos')),
                ],
              ),
              // Shows the content of the selected tab. The page scrolls as one,
              // so the tab content is not given a fixed height.
              Builder(
                builder: (context) {
                  final controller = DefaultTabController.of(context);
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, _) {
                      switch (controller.index) {
                        case 1:
                          return _about();
                        case 2:
                          return _photos();
                        default:
                          return _posts();
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabLabel(String text) {
    return CustomText(text: text, fontSize: 15, color: AppColors.black);
  }

  // Enhancement 3: the Posts tab reuses PostCard.
  Widget _posts() {
    return Container(
      color: AppColors.background,
      child: Column(
        children: [
          for (int i = 0; i < _wallPosts.length; i++)
            PostCard(
              userName: _wallPosts[i].authorName,
              postContent: _wallPosts[i].text,
              numOfLikes: _wallPosts[i].likes,
              date: _wallPosts[i].date,
              comments: _wallPosts[i].comments,
              shares: _wallPosts[i].shares,
              imageUrl: _wallPosts[i].imageUrl,
              profileImageUrl: _wallPosts[i].profileImageUrl,
              onLike: () => _likePost(i),
            ),
        ],
      ),
    );
  }

  // Enhancement 4: the About tab. Change the text to be about you.
  Widget _about() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Works',
          post: 'Student Developer',
          description: 'Building apps in Mobile Programming',
          icon: Icon(Icons.work, size: 35),
        ),
        const CustomInformation(
          name: 'Studied',
          post: 'National University',
          description: 'BSIT Mobile and Web Applications',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        const CustomInformation(
          name: 'Lives in',
          post: 'Manila',
          description: 'Philippines',
          icon: Icon(Icons.home, size: 35),
        ),
        CustomInformation(
          name: 'Relationship',
          post: 'Single',
          description: 'Focused on finishing the lab activities',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
        // Empty imageUrl and no icon: shows the person-icon fallback.
        const CustomInformation(
          name: 'Joined',
          post: 'December 2026',
          description: 'Kwentuhan member',
          imageUrl: '',
        ),
      ],
    );
  }

  // Enhancement 5: the Photos tab, built with GridView.count.
  // Each photo can be an asset path or a network URL.
  Widget _photos() {
    const photos = <String>[
      'assets/images/dave.jpg',
      'assets/images/james.jpg',
      'assets/images/post_image.jpg',
      'https://picsum.photos/id/237/400/400',
      'https://picsum.photos/id/1025/400/400',
      'https://picsum.photos/id/1074/400/400',
    ];
    return GridView.count(
      // The page already scrolls, so the grid sizes itself and does not scroll.
      shrinkWrap: true,
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        for (final photo in photos) buildImage(photo, fit: BoxFit.cover),
      ],
    );
  }
}
