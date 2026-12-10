import 'package:material_ui/material_ui.dart';

// Values used in many places: the app name and colors for the app.
// Change these values to fit your own app.

// Enhancement 4: the name of the social media app.
const String appName = 'Kwentuhan';

// Enhancement 5: the color palette (purple theme).
// The names are kept from Lab 1A so the screens keep working.
class AppColors {
  AppColors._();

  // Main brand color, used for the app bar title and the like button.
  // (The name stays facebookBlue because the screens already use it.)
  static const Color facebookBlue = Color(0xFF6C3CE0);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFEDE8FA);
  static const Color background = Color(0xFFF4F1FB);
}

// Lab 3A, Enhancement 1: one helper for asset AND network images.
// - null or empty value -> returns null (the caller shows a fallback).
// - starts with http    -> NetworkImage.
// - anything else       -> AssetImage.
ImageProvider? imageProviderFor(String? path) {
  if (path == null || path.trim().isEmpty) return null;
  if (path.startsWith('http://') || path.startsWith('https://')) {
    return NetworkImage(path);
  }
  return AssetImage(path);
}

// A rectangular image that works for asset and network paths.
// It shows [fallback] (a grey box) when the value is empty or fails to load.
Widget buildImage(
  String? path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  Widget? fallback,
}) {
  final Widget box = fallback ??
      Container(
        width: width,
        height: height,
        color: AppColors.lightGrey,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported, color: AppColors.grey),
      );
  final provider = imageProviderFor(path);
  if (provider == null) return box;
  return Image(
    image: provider,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (context, error, stackTrace) => box,
  );
}

// A round avatar that works for asset and network paths.
// It shows a person icon when the value is empty.
Widget buildAvatar(String? path, {required double radius}) {
  final provider = imageProviderFor(path);
  return CircleAvatar(
    radius: radius,
    backgroundColor: AppColors.lightGrey,
    backgroundImage: provider,
    // Does nothing if the image is missing; the icon below is not shown
    // then, so the grey circle stays.
    onBackgroundImageError: provider == null ? null : (_, _) {},
    child: provider == null
        ? Icon(Icons.person, color: AppColors.grey, size: radius)
        : null,
  );
}
