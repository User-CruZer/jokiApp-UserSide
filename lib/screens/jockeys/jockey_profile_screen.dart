import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../services/data_service.dart';
import '../../widgets/common/status_badge.dart';
import '../../widgets/common/star_rating.dart';

class JockeyProfileScreen extends StatelessWidget {
  final int userId;

  const JockeyProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final user = DataService.getUserById(userId);
    final profile = DataService.getProfileByUserId(userId);

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Joki tidak ditemukan')),
      );
    }

    final reviews =
        DataService.getReviews(jockeyId: userId);

    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor:
                          AppTheme.primaryColor.withAlpha(40),
                      child: Text(
                        Helpers.initials(user.name),
                        style: const TextStyle(
                          fontSize: 28,
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          StatusBadge(status: user.status),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (profile?.bio != null) ...[
              const Text(
                'Bio',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                profile!.bio!,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (reviews.isNotEmpty) ...[
              const Text(
                'Ulasan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ...reviews.map((review) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              StarRating(
                                  rating: review.rating.toDouble(),
                                  size: 14),
                              const Spacer(),
                              Text(
                                Helpers.timeAgo(review.createdAt ?? DateTime(2000)),
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                          if (review.reviewText != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              review.reviewText!,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )),
            ],
          ],
        ),
      ),
    );
  }
}
