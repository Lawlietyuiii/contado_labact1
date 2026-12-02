import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// One notification row: an avatar icon, a name, what was posted,
// and a short description.
// Note: CustomText already scales fontSize with .sp, so plain numbers
// are passed to it here.

class Notification extends StatelessWidget {
  const Notification(
      {super.key,
      required this.name,
      required this.post,
      required this.description});

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          Icon(
            Icons.person,
            size: ScreenUtil().setSp(50),
          ),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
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
                  text: 'Posted: $post',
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
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
