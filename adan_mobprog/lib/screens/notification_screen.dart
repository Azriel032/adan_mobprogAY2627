import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      'Richmond Adan', 
      'Jeolee on Top', 
      'Shared your post.'
      ),
    _NotificationData(
      'EJ Rosales', 
      'Yow Yow Yow @Richmond Adan', 
      'Reacted to your post.'
      ),
    _NotificationData(
      'National University',
      'Stream Closer by: Gehlee!',
      'Mentioned you in a post.',
    ),
    _NotificationData(
      'Christian Gal',
      'Pasko season na, Tara ride!',
      'Commented on your post.',
    ),
    _NotificationData(
      'Rob Cunanan', 
      'Daily progress', 
      'Liked your post.'
      ),
    _NotificationData(
      'Milan Liwanag',
      'New Meta League',
      'Reacted to your post.',
    ),
    _NotificationData(
      'EJ Rosales',
      'Good Luck mga erp!',
      'Commented on your post.',
    ),
    _NotificationData(
      'Christian Gal',
      'Class notes',
      'Mentioned you in a post.',
    ),
    _NotificationData(
      'Rob Cunanan', 
      'Coffee and code', 
      'Liked your post.'
      ),
    _NotificationData(
      'CCIT Community',
      'Looking forward',
      'Reacted to your post.',
    ),
    _NotificationData(
      'Milan Liwanag',
      'Watch Party T1 group',
      'Invited you to join a discussion.',
    ),
    _NotificationData(
      'National University',
      'Campus life',
      'Commented on your post.',
    ),
    _NotificationData(
      'Rob Cunanan', 
      'GTA 6 Update', 
      'Liked your post.'
      ),
    _NotificationData(
      'Richmond Adan',
      'New semester',
      'Mentioned you in a post.',
    ),
    _NotificationData(
    'Christian Gal', 
    'Team meeting', 
    'Reacted to your post.'
    ),
    _NotificationData(
      'EJ Rosales', 
      'Great work!', 
      'Commented on your post.'
      ),
    _NotificationData(
      'Milan Liwanag', 
      'Photo memories', 
      'Liked your post.'
      ),
    _NotificationData(
      'Richmond Adan',
      'Learning Flutter',
      'Mentioned you in a post.',
    ),
    _NotificationData(
      'CCIT Community',
      'Community event',
      'Reacted to your post.',
    ),
    _NotificationData(
      'National University',
      'See you soon',
      'Commented on your post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_TEXT_COLOR_WHITE,
      width: double.infinity,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
          );
        },
        separatorBuilder: (context, index) => const Divider(height: 1),
      ),
    );
  }
}

class _NotificationData {
  const _NotificationData(this.name, this.post, this.description);

  final String name;
  final String post;
  final String description;
}
