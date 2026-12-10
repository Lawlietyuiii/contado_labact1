import '../widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// The Notifications tab: a scrollable list of 20 notifications.
// Each row is one CustomInformation widget, built from a list,
// the same way NewsFeedScreen builds its posts.

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  // Lab 3A: asset path or network URL. Empty -> person icon fallback.
  final String? imageUrl;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<NotificationData> _notifications = [
    NotificationData(
      name: 'Maria Santos',
      post: 'Photo',
      description: 'Maria shared a photo from the library.',
    ),
    NotificationData(
      name: 'Paolo Reyes',
      post: 'Status',
      description: 'Paolo posted about his coffee addiction.',
    ),
    NotificationData(
      name: 'Angela Cruz',
      post: 'Event',
      description: 'Angela invited you to a group study night.',
    ),
    NotificationData(
      name: 'Mark Villanueva',
      post: 'Video',
      description: 'Mark uploaded a Flutter hot reload demo.',
    ),
    NotificationData(
      name: 'Jasmine Lim',
      post: 'Story',
      description: 'Jasmine added a new story.',
    ),
    NotificationData(
      name: 'Carlo Mendoza',
      post: 'Status',
      description: 'Carlo is feeling sleepy after the exam.',
    ),
    NotificationData(
      name: 'Bea Navarro',
      post: 'Photo',
      description: 'Bea posted photos from the school fair.',
    ),
    NotificationData(
      name: 'Ken Aquino',
      post: 'Link',
      description: 'Ken shared an article about mobile apps.',
    ),
    NotificationData(
      name: 'James Manuel',
      post: 'Photo',
      description: 'James posted a new photo.',
      imageUrl: 'assets/images/james.jpg',
    ),
    NotificationData(
      name: 'Dave Contado',
      post: 'Status',
      description: 'Dave asked if you are still okay.',
      imageUrl: 'assets/images/dave.jpg',
    ),
    NotificationData(
      name: 'Rina Garcia',
      post: 'Video',
      description: 'Rina shared a short video of her project.',
    ),
    NotificationData(
      name: 'Luis Ramos',
      post: 'Status',
      description: 'Luis finished his lab activity early.',
    ),
    NotificationData(
      name: 'Trisha Bautista',
      post: 'Photo',
      description: 'Trisha added photos to the class album.',
    ),
    NotificationData(
      name: 'Joel Fernandez',
      post: 'Event',
      description: 'Joel created an event for the project meeting.',
    ),
    NotificationData(
      name: 'Nina Castillo',
      post: 'Story',
      description: 'Nina posted a story about her weekend.',
    ),
    NotificationData(
      name: 'Gab Ocampo',
      post: 'Status',
      description: 'Gab is looking for a groupmate.',
    ),
    NotificationData(
      name: 'Hannah Diaz',
      post: 'Link',
      description: 'Hannah shared a list of Flutter tips.',
    ),
    NotificationData(
      name: 'Rafael Tan',
      post: 'Photo',
      description: 'Rafael posted a photo of his new setup.',
    ),
    NotificationData(
      name: 'Sofia Pascual',
      post: 'Video',
      description: 'Sofia uploaded a video of the school event.',
    ),
    NotificationData(
      name: 'Miguel Soriano',
      post: 'Status',
      description: 'Miguel posted a reminder about the deadline.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item.name,
            post: 'Posted: ${item.post}',
            description: item.description,
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}
