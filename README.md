# Lab Activity 1: Discussion
By using an optional imageAsset parameter, conditional rendering, and Flutter's Image.asset() widget, the NewsFeedCard can dynamically display images only when available. This makes the news feed more flexible, reusable, and user-friendly while preventing application crashes caused by missing image files.

# Lab Activity 2: Discussion

**Posts and notifications.** I made a `Post` class and a `NotificationData` class to hold the values of each item. Then I put them in lists and used `ListView.builder` (posts) and `ListView.separated` (notifications) to build one widget per item. This way, I only write the card design once and can add more items just by adding to the list. A `ListView` also scrolls, so 20 notifications do not overflow like a `Column` does.

**Enhancement 1 (dynamic post).** Each post now has its own likes, comments, shares, and date. The image shows only when `imageAsset` is not null. The avatar shows a profile image when there is one, and a person icon when there is none.

**Enhancement 2 (dynamic AppBar title).** I made a list of titles in the same order as the pages. The AppBar uses `_titles[_selectedIndex]`, so the title changes when I tap a tab.

**Enhancement 3 (more BottomNavigationBarItem).** I added Friends, Videos, and Menu. With more than 3 items, the bar must use `BottomNavigationBarType.fixed` so all labels stay visible.

**Enhancement 4 (app name).** The app name is now `Kwentuhan`. It is stored in `appName` in `constants.dart` and used in the AppBar and in `MaterialApp`.

**Enhancement 5 (color palette).** I changed the values in `AppColors` in `constants.dart` to a purple theme. I kept the names so the screens still work.

**Challenges and how I fixed them.**
- `Notification` has the same name as a Flutter class, so I imported my file with `as notif`.
- Long notification text overflowed the row, so I wrapped the text column in `Expanded`.
- Missing avatar images caused errors for new posts, so I added an optional `avatarAsset` with an icon fallback.
- `CustomText` already scales the font with `.sp`, so I passed plain numbers to avoid scaling twice.

# Lab Activity 3: Discussion

**Integrating widgets into another screen.** I built `ProfileScreen` (a new tab in the bottom bar) out of widgets I already had, so I only write each design once:
- `PostCard` (renamed from `NewsFeedCard`) is used in the newsfeed and in the Posts tab of the profile.
- `CustomInformation` (renamed from `Notification`) is used in the Notifications tab and in the About tab.
- `CustomButton` is a new reusable button with three types (`elevated`, `outlined`, `text`) used for Follow and Message.
- The Photos tab uses `GridView.count`.

I pass the data into each widget through its constructor, so the same widget looks different in each screen.

**Enhancement 1 (my name, asset and network images, fallback).** The profile name is my name. I added `imageProviderFor`, `buildImage`, and `buildAvatar` in `constants.dart`. If the value starts with `http`, they use `NetworkImage`; otherwise `AssetImage`. If the value is null or empty, or the image fails to load, a fallback is shown (a person icon or a grey box). `PostCard` and `CustomInformation` use them, so the newsfeed and notification screens handle both kinds of image.

**Enhancement 2 (followers and following).** The numbers are stored in `_followers` and `_following` and shown in a `Row` with `CustomText`.

**Enhancement 3 (reuse the post card).** The Posts tab builds `PostCard` widgets from a list of `Post` objects, the same model the newsfeed uses.

**Enhancement 4 (About tab).** The About tab is a `Column` of `CustomInformation` rows about me (works, studied, lives in, relationship, joined).

**Enhancement 5 (Photos tab).** The Photos tab uses `GridView.count` with 2 columns and 10 px spacing.

**Challenges and how I fixed them.**
- The profile page scrolls as a whole, and a `GridView` inside a scroll view has no height. I set `shrinkWrap: true` and `NeverScrollableScrollPhysics` so the grid takes its own size and the page does the scrolling.
- Showing the selected tab's content without a fixed height: I used `DefaultTabController.of(context)` with an `AnimatedBuilder` so the content changes when the tab changes.
- `PostCard` and `CustomInformation` had asset-only images. I moved the asset and network logic into shared helper functions so the fallback is written once.
- Renaming the files broke imports, so I updated every import and class name that used `newsfeed_card` and `notification`.
- `CustomText` already scales the font with `.sp`, so I pass plain numbers to avoid scaling twice.
