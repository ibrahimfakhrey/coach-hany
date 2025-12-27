import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';
import '../models/notification.dart';

class MessageFeedCard extends StatelessWidget {
  final AppNotification notification;

  const MessageFeedCard({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          // Could navigate to a detailed view or expand the message
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Text(
                _formatTime(notification.createdAt),
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.deepGreen.withOpacity(0.6),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Linkify(
                  onOpen: (link) async {
                    try {
                      final uri = Uri.parse(link.url);
                      // Try multiple launch modes for Samsung/older device compatibility
                      try {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      } catch (e) {
                        try {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalNonBrowserApplication,
                          );
                        } catch (e) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.platformDefault,
                          );
                        }
                      }
                    } catch (e) {
                      debugPrint('Error opening link: $e');
                    }
                  },
                  text: notification.text ?? '',
                  textAlign: TextAlign.right,
                  style: AppTextStyles.bodySmall,
                  linkStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.softTeal.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.message,
                  color: AppColors.primaryTeal,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays > 0) {
      return '${diff.inDays}د';
    } else if (diff.inHours > 0) {
      return '${diff.inHours}س';
    } else {
      return '${diff.inMinutes}د';
    }
  }
}
