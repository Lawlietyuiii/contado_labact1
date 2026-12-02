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
