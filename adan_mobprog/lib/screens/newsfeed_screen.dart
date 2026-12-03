import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<_PostData> _posts = [
    _PostData(
      'Richmond Adan', 
      'Wazzup, Geng!', 
      20, 
      'November 23',
      profileImage: 'assets/assets/images/pfp1.jpg',
      ),
    _PostData(
      'National University',
      'Stream Closer by: Gehlee!',
      50,
      'December 2',
      hasImage: true,
      image: 'assets/assets/images/NUCCITLogo_Black.png',
      profileImage: 'assets/assets/images/pfp2.jpg',
    ),
    _PostData(
      'EJ Rosales', 
      'Kamusta, Mga Ropa!', 
      100, 
      'October 11',
      profileImage: 'assets/assets/images/pfp1.jpg',
      ),
    _PostData(
      'Christian Gal',
      'Lets go for a ride.',
      35,
      'December 2',
      hasImage: true,
      image: 'assets/assets/images/NUCCITLogo_White.png',
      profileImage: 'assets/assets/images/pfp2.jpg',
    ),
    _PostData(
      'Rob Cunanan',
      'GTA 6 chapter 1 done',
      18,
      'December 4',
      profileImage: 'assets/assets/images/pfp1.jpg',
    ),
    _PostData(
      'Milan Liwanag',
      'League Maghapon',
      42,
      'December 5',
      hasImage: true,
      image: 'assets/assets/images/owl.jpg',
      profileImage: 'assets/assets/images/pfp2.jpg',
    ),
    _PostData(
      'EJ Rosales',
      'Sino G mag kape',
      27,
      'December 7',
      profileImage: 'assets/assets/images/pfp1.jpg',
    ),
    _PostData(
      'Christian Gal',
      'Sharing a few notes from today’s class.',
      13,
      'December 8',
      profileImage: 'assets/assets/images/pfp2.jpg',
    ),
    _PostData(
      'Rob Cunanan',
      'Study Time!',
      31,
      'December 10',
      hasImage: true,
      image: 'assets/assets/images/owl.jpg',
      profileImage: 'assets/assets/images/pfp1.jpg',
    ),
    _PostData(
      'CCIT Community',
      'What are you looking forward to this month?',
      64,
      'December 12',
      profileImage: 'assets/assets/images/NUCCITLogo_Black.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final post in _posts)
          NewsFeedCard(
            userName: post.author,
            postContent: post.content,
            numOfLikes: post.likes,
            date: post.date,
            hasImage: post.hasImage,
            assetImage: post.image,
            profileAssetImage: post.profileImage,
          ),
      ],
    );
  }
}

class _PostData {
  const _PostData(
    this.author,
    this.content,
    this.likes,
    this.date, {
    this.hasImage = false,
    this.image,
    this.profileImage,
  });

  final String author;
  final String content;
  final int likes;
  final String date;
  final bool hasImage;
  final String? image;
  final String? profileImage;
}
