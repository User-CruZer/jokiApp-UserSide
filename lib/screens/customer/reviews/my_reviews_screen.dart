import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/helpers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/customer_provider.dart';
import '../../../widgets/common/star_rating.dart';
import '../../../widgets/common/empty_state.dart';

class MyReviewsScreen extends StatefulWidget {
  const MyReviewsScreen({super.key});

  @override
  State<MyReviewsScreen> createState() => _MyReviewsScreenState();
}

class _MyReviewsScreenState extends State<MyReviewsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ulasan Saya')),
        body: const Center(child: Text('Silakan login terlebih dahulu')),
      );
    }

    final customerProv = context.read<CustomerProvider>();
    final reviews = customerProv.getMyReviews(user.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Ulasan Saya')),
      body: reviews.isEmpty
          ? const EmptyState(
              icon: Icons.reviews_outlined,
              title: 'Belum Ada Ulasan',
              subtitle: 'Anda belum memberikan ulasan apapun',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final review = reviews[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            StarRating(
                                rating: review.rating.toDouble(),
                                size: 16),
                            if (review.isApproved)
                              const Icon(Icons.check_circle,
                                  color: AppTheme.successColor,
                                  size: 16)
                            else
                              const Icon(Icons.access_time,
                                  color: AppTheme.warningColor,
                                  size: 16),
                          ],
                        ),
                        if (review.reviewText != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            review.reviewText!,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            if (review.service != null)
                              Text(
                                review.service!.name,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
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
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
