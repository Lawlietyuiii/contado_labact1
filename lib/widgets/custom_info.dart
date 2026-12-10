import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One information row (formerly Notification). It is used in the
// Notifications tab AND in the About tab of the profile.
// The leading picture is chosen in this order:
//   1. icon       (a custom Icon widget)
//   2. imageUrl   (asset path or network URL)
//   3. a person icon as the fallback when both are empty.
// Note: CustomText already scales fontSize with .sp, so plain numbers
// are passed to it here.

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  Widget _leading() {
    if (icon != null) return icon!;
    return buildAvatar(imageUrl, radius: ScreenUtil().setSp(25));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          // Expanded keeps long descriptions from overflowing the row.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: 13,
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 12,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
