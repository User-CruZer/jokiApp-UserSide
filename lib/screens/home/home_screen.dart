import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';
import '../../providers/game_provider.dart';
import '../../providers/service_provider.dart';
import '../../services/data_service.dart';
import '../../widgets/common/app_drawer.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GameProvider>().loadGames();
      context.read<ServiceProvider>().loadServices(isFeatured: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isLoggedIn = auth.isLoggedIn;
    final company = DataService.getCompanyInfo();

    return Scaffold(
      drawer: isLoggedIn ? const AppDrawer() : null,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.primaryColor,
                      AppTheme.surfaceColor,
                    ],
                    stops: [0.0, 0.6],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        Text(
                          company.name,
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          company.tagline,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 24),
                        if (isLoggedIn) ...[
                          Text(
                            'Halo, ${auth.currentUser!.name}!',
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildHeroButton(
                            'Pesan Sekarang',
                            () => Navigator.pushNamed(
                                context, '/services'),
                          ),
                        ] else ...[
                          Row(
                            children: [
                              _buildHeroButton(
                                'Masuk',
                                () =>
                                    Navigator.pushNamed(context, '/login'),
                              ),
                              const SizedBox(width: 12),
                              _buildHeroButton(
                                'Daftar',
                                () => Navigator.pushNamed(
                                    context, '/register'),
                                isOutlined: true,
                              ),
                            ],
                          ),
                        ],
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              if (isLoggedIn)
                Builder(
                  builder: (ctx) => IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () => Scaffold.of(ctx).openDrawer(),
                  ),
                ),
            ],
          ),
          SliverToBoxAdapter(
            child: _buildStatsBar(company),
          ),
          SliverToBoxAdapter(
            child: _buildSectionHeader('Game Populer', () {
              Navigator.pushNamed(context, '/games');
            }),
          ),
          SliverToBoxAdapter(
            child: _buildGamesList(),
          ),
          SliverToBoxAdapter(
            child: _buildSectionHeader('Layanan Populer', () {
              Navigator.pushNamed(context, '/services');
            }),
          ),
          SliverToBoxAdapter(
            child: _buildFeaturedServices(),
          ),
          SliverToBoxAdapter(
            child: _buildJockeysSection(),
          ),
          SliverToBoxAdapter(
            child: _buildFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroButton(String label, VoidCallback onTap,
      {bool isOutlined = false}) {
    if (isOutlined) {
      return OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white54),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label),
      );
    }
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: Text(label),
    );
  }

  Widget _buildStatsBar(dynamic company) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      color: AppTheme.surfaceColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem(
              Icons.people, '${company.totalCustomers}', 'Pelanggan'),
          _buildStatItem(Icons.person, '${company.totalJockeys}', 'Joki'),
          _buildStatItem(
              Icons.check_circle, '${company.totalOrdersCompleted}', 'Selesai'),
          _buildStatItem(Icons.star, company.averageRating.toString(), 'Rating'),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 24),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textPrimary)),
        Text(label,
            style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 11)),
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onSeeAll) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
          TextButton(
            onPressed: onSeeAll,
            child: const Text('Lihat Semua'),
          ),
        ],
      ),
    );
  }

  Widget _buildGamesList() {
    return Consumer<GameProvider>(
      builder: (context, gp, _) {
        final games = gp.games;
        if (games.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: games.length,
            itemBuilder: (context, index) {
              final game = games[index];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(
                    context, '/games/${game.slug}'),
                child: Container(
                  width: 110,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppTheme.primaryColor
                            .withAlpha(40),
                        child: Text(
                          Helpers.initials(game.name),
                          style: const TextStyle(
                              fontSize: 20,
                              color: AppTheme.primaryColor),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          game.name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildFeaturedServices() {
    return Consumer<ServiceProvider>(
      builder: (context, sp, _) {
        final services = sp.services;
        if (services.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: services.length,
            itemBuilder: (context, index) {
              final service = services[index];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(
                    context, '/services/${service.slug}'),
                child: Container(
                  width: 200,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.type,
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        service.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.textPrimary),
                      ),
                      const Spacer(),
                      if (service.hasDiscount)
                        Text(
                          Helpers.formatCurrency(service.price),
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 12,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      Text(
                        Helpers.formatCurrency(service.discountedPrice),
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (service.estimatedDuration != null)
                        Text(
                          service.estimatedDuration!,
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildJockeysSection() {
    final jockeys = DataService.getJockeys();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Top Joki', () {
          Navigator.pushNamed(context, '/jockeys');
        }),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: jockeys.length,
            itemBuilder: (context, index) {
              final jockey = jockeys[index];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(
                    context, '/jockeys/${jockey.id}'),
                child: Container(
                  width: 80,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppTheme.surfaceLight,
                        child: Text(
                          Helpers.initials(jockey.name),
                          style: const TextStyle(
                              color: AppTheme.primaryColor),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        jockey.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, color: AppTheme.textPrimary),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          ),
        ],
      );
  }

  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      padding: const EdgeInsets.all(24),
      color: AppTheme.surfaceColor,
      child: const Column(
        children: [
          Text(
            'JasaJoki',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Partner Gaming Terpercaya',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
          ),
          SizedBox(height: 16),
          Text(
            '© 2024 JasaJoki. All rights reserved.',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
