import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../providers/game_provider.dart';
import '../../providers/service_provider.dart';
import '../../services/data_service.dart';

class GameDetailScreen extends StatelessWidget {
  final String slug;

  const GameDetailScreen({super.key, required this.slug});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GameProvider, ServiceProvider>(
      builder: (context, gp, sp, _) {
        final game = gp.getGameBySlug(slug);

        if (game == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            gp.loadGames();
            sp.loadServices();
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final services = DataService.getServices(gameId: game.id);

        return Scaffold(
          appBar: AppBar(title: Text(game.name)),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryColor.withAlpha(60),
                        AppTheme.surfaceColor,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor:
                            AppTheme.primaryColor.withAlpha(40),
                        child: Text(
                          Helpers.initials(game.name),
                          style: const TextStyle(
                            fontSize: 32,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        game.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (game.genre != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            game.genre!,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      if (game.publisher != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            game.publisher!,
                            style: const TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      if (game.description != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          game.description!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Layanan Tersedia',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (services.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(32),
                            child: Text(
                              'Belum ada layanan untuk game ini',
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          ),
                        )
                      else
                        ...services.map((service) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                contentPadding:
                                    const EdgeInsets.all(12),
                                title: Text(
                                  service.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Text(
                                      service.type,
                                      style: const TextStyle(
                                          fontSize: 12),
                                    ),
                                    if (service.estimatedDuration !=
                                        null)
                                      Text(
                                        'Estimasi: ${service.estimatedDuration}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.textMuted,
                                        ),
                                      ),
                                  ],
                                ),
                                trailing: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.end,
                                  children: [
                                    if (service.hasDiscount)
                                      Text(
                                        Helpers.formatCurrency(
                                            service.price),
                                        style: const TextStyle(
                                          decoration:
                                              TextDecoration
                                                  .lineThrough,
                                          color: AppTheme.textMuted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    Text(
                                      Helpers.formatCurrency(
                                          service.discountedPrice),
                                      style: const TextStyle(
                                        color: AppTheme.primaryColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () => Navigator.pushNamed(
                                    context,
                                    '/services/${service.slug}'),
                              ),
                            )),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
