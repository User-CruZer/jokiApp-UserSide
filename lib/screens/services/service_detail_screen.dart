import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../providers/service_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/customer_provider.dart';
import '../../services/data_service.dart';
import '../../widgets/common/star_rating.dart';

class ServiceDetailScreen extends StatefulWidget {
  final String slug;

  const ServiceDetailScreen({super.key, required this.slug});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceProvider>().loadServiceBySlug(widget.slug);
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final customerProv = context.watch<CustomerProvider>();

    return Consumer<ServiceProvider>(
      builder: (context, sp, _) {
        final service = sp.currentService;

        if (service == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final game = DataService.getGameById(service.gameId);
        final jockeys = DataService.getJockeys();
        final reviews = DataService.getReviews(gameId: service.gameId);

        return Scaffold(
          appBar: AppBar(title: Text(service.name)),
          bottomNavigationBar: auth.isLoggedIn
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        try {
                          customerProv.cartService.add(service.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Ditambahkan ke keranjang'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: AppTheme.errorColor,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Tambah ke Keranjang'),
                    ),
                  ),
                )
              : null,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service.name,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    service.type,
                                    style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                if (service.hasDiscount)
                                  Text(
                                    Helpers.formatCurrency(
                                        service.price),
                                    style: const TextStyle(
                                      decoration:
                                          TextDecoration.lineThrough,
                                      color: AppTheme.textMuted,
                                      fontSize: 14,
                                    ),
                                  ),
                                Text(
                                  Helpers.formatCurrency(
                                      service.discountedPrice),
                                  style: const TextStyle(
                                    color: AppTheme.primaryColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        if (service.estimatedDuration != null) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16,
                                  color: AppTheme.textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                'Estimasi: ${service.estimatedDuration}',
                                style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (game != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            AppTheme.primaryColor.withAlpha(40),
                        child: Text(
                          Helpers.initials(game.name),
                          style: const TextStyle(
                              color: AppTheme.primaryColor),
                        ),
                      ),
                      title: Text(game.name),
                      subtitle: Text(game.genre ?? ''),
                    ),
                  ),
                ],
                if (service.description != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service.description!,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
                if (service.requirements != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Persyaratan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.warningColor.withAlpha(15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: AppTheme.warningColor.withAlpha(40)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline,
                            size: 16, color: AppTheme.warningColor),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            service.requirements!,
                            style: const TextStyle(
                              color: AppTheme.warningColor,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (service.whatsIncluded != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Termasuk',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...service.whatsIncluded!
                      .split('\n')
                      .map((item) => Padding(
                            padding:
                                const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.check,
                                    size: 16,
                                    color: AppTheme.successColor),
                                const SizedBox(width: 8),
                                Text(item),
                              ],
                            ),
                          )),
                ],
                const SizedBox(height: 16),
                const Text(
                  'Joki Tersedia',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: jockeys.length,
                    itemBuilder: (context, index) {
                      final j = jockeys[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Chip(
                          avatar: CircleAvatar(
                            backgroundColor: AppTheme.surfaceLight,
                            child: Text(
                              Helpers.initials(j.name),
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                          label: Text(j.name, style: const TextStyle(fontSize: 12)),
                        ),
                      );
                    },
                  ),
                ),
                if (reviews.isNotEmpty) ...[
                  const SizedBox(height: 16),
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
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor:
                                        AppTheme.surfaceLight,
                                    child: Text(
                                      Helpers.initials(
                                          review.customer?.name ?? '?'),
                                      style: const TextStyle(
                                          fontSize: 10),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          review.customer?.name ?? '',
                                          style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.w600,
                                              fontSize: 13),
                                        ),
                                        Text(
                                          Helpers.timeAgo(
                                              review.createdAt ?? DateTime(2000)),
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color:
                                                AppTheme.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  StarRating(
                                      rating: review.rating.toDouble(),
                                      size: 14),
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
      },
    );
  }
}
