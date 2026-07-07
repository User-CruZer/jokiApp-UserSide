import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/customer_provider.dart';
import '../../../widgets/common/star_rating.dart';
import '../../../models/order.dart';

class ReviewOrderScreen extends StatefulWidget {
  const ReviewOrderScreen({super.key});

  @override
  State<ReviewOrderScreen> createState() => _ReviewOrderScreenState();
}

class _ReviewOrderScreenState extends State<ReviewOrderScreen> {
  double _rating = 5;
  final _reviewController = TextEditingController();

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    final order =
        ModalRoute.of(context)?.settings.arguments as Order?;
    if (order == null) return;

    final auth = context.read<AuthProvider>();
    final cp = context.read<CustomerProvider>();
    final user = auth.currentUser;
    if (user == null) return;

    cp.submitReview(
      orderId: order.id,
      customerId: user.id,
      jockeyId: order.jockeyId,
      gameId: order.gameId,
      serviceId: order.serviceId,
      rating: _rating.toInt(),
      reviewText: _reviewController.text.trim().isNotEmpty
          ? _reviewController.text.trim()
          : null,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ulasan berhasil dikirim!'),
        backgroundColor: AppTheme.successColor,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final order =
        ModalRoute.of(context)?.settings.arguments as Order?;

    return Scaffold(
      appBar: AppBar(title: const Text('Beri Ulasan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Bagaimana pengalaman Anda?',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      order?.service?.name ?? '',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    StarRating(
                      rating: _rating,
                      size: 40,
                      interactive: true,
                      onRatingChanged: (r) =>
                          setState(() => _rating = r),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_rating.toInt()} dari 5',
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _reviewController,
              decoration: const InputDecoration(
                labelText: 'Tulis ulasan (opsional)',
                hintText: 'Ceritakan pengalaman Anda...',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Nanti Saja'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _submitReview,
                    child: const Text('Kirim Ulasan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
