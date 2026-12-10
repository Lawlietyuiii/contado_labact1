import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

// The newsfeed: a list of 10 posts.
// Enhancement 1: every post has its own values (likes, comments, shares),
// its own date, and an image only when imageUrl is not empty.
// Lab 3A: imageUrl and profileImageUrl accept an asset path or a network URL.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String? profileImageUrl;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    // Post 1: my post. Post 2: my classmate's post (from Lab 1A).
    Post(
      authorName: 'Dave Contado',
      date: 'November 23',
      text: 'Kaya pa ba??',
      likes: 100,
      comments: 12,
      shares: 3,
      imageUrl: null,
      profileImageUrl: 'assets/images/dave.jpg',
    ),
    Post(
      authorName: 'James Manuel',
      date: 'December 2',
      text: 'Feeling hot! might delete later ;)) huzzbaiting btw',
      likes: 200,
      comments: 42,
      shares: 5,
      // If the image file is missing, the card shows a grey placeholder.
      imageUrl: 'assets/images/post_image.jpg',
      profileImageUrl: 'assets/images/james.jpg',
    ),
    // 8 more posts to reach 10.
    Post(
      authorName: 'Maria Santos',
      date: 'December 1',
      text: 'Finally finished our mobile programming lab. Sana all tapos na!',
      likes: 56,
      comments: 8,
      shares: 1,
    ),
    Post(
      authorName: 'Paolo Reyes',
      date: 'November 30',
      text: 'Coffee first, bugs later.',
      likes: 83,
      comments: 15,
      shares: 2,
      imageUrl: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Angela Cruz',
      date: 'November 29',
      text: 'Group study at the library tonight. Who is coming?',
      likes: 41,
      comments: 20,
      shares: 0,
    ),
    Post(
      authorName: 'Mark Villanueva',
      date: 'November 28',
      text: 'Flutter hot reload is the best thing ever.',
      likes: 120,
      comments: 18,
      shares: 7,
      imageUrl: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Jasmine Lim',
      date: 'November 27',
      text: 'Rainy day, warm milk tea, and a long to-do list.',
      likes: 64,
      comments: 6,
      shares: 2,
    ),
    Post(
      authorName: 'Carlo Mendoza',
      date: 'November 26',
      text: 'Who else is sleepy after the exam? Please send help.',
      likes: 95,
      comments: 31,
      shares: 4,
    ),
    Post(
      authorName: 'Bea Navarro',
      date: 'November 25',
      text: 'The school fair was so fun! Here are some photos.',
      likes: 150,
      comments: 27,
      shares: 9,
      imageUrl: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Ken Aquino',
      date: 'November 24',
      text: 'Reminder: submit your lab activity before the deadline.',
      likes: 77,
      comments: 10,
      shares: 6,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          userName: post.authorName,
          postContent: post.text,
          numOfLikes: post.likes,
          date: post.date,
          comments: post.comments,
          shares: post.shares,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
