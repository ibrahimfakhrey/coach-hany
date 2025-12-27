import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/notification.dart';
import '../utils/constants.dart';

class NotificationCard extends StatelessWidget {
  final AppNotification? notification;

  const NotificationCard({
    super.key,
    this.notification,
  });

  @override
  Widget build(BuildContext context) {
    if (notification == null || !notification!.hasContent) {
      return _buildEmptyCard();
    }

    return Card(
      color: AppColors.softTeal,
      elevation: 6,
      shadowColor: AppColors.deepGreen.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image if available
            if (notification!.displayImageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: notification!.displayImageUrl!,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Container(
                    height: 200,
                    color: AppColors.lightMint.withOpacity(0.3),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryTeal,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 200,
                    color: AppColors.lightMint.withOpacity(0.3),
                    child: const Icon(
                      Icons.image_not_supported,
                      color: AppColors.deepGreen,
                      size: 48,
                    ),
                  ),
                ),
              ),
            
            // Text if available
            if (notification!.text != null) ...[
              if (notification!.displayImageUrl != null)
                const SizedBox(height: 16),
              Linkify(
                onOpen: (link) async {
                  try {
                    final uri = Uri.parse(link.url);
                    // Try multiple launch modes for Samsung/older device compatibility
                    // Skip canLaunchUrl check as it fails on some Samsung devices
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
                text: notification!.text!,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.deepGreen,
                  height: 1.6,
                ),
                linkStyle: const TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                  height: 1.6,
                ),
              ),
            ],
            
            // Timestamp
            const SizedBox(height: 12),
            Text(
              _formatDate(notification!.createdAt),
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.deepGreen.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCard() {
    return Card(
      color: AppColors.softTeal,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 64,
              color: AppColors.deepGreen.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.noNotifications,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.deepGreen.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} - ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
