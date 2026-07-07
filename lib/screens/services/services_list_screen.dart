import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../providers/service_provider.dart';
import '../../providers/game_provider.dart';
import '../../services/data_service.dart';

class ServicesListScreen extends StatefulWidget {
  const ServicesListScreen({super.key});

  @override
  State<ServicesListScreen> createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends State<ServicesListScreen> {
  int? _selectedGameId;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceProvider>().loadServices();
      context.read<GameProvider>().loadGames();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final games = context.watch<GameProvider>().games;

    return Scaffold(
      appBar: AppBar(title: const Text('Layanan')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari layanan...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildFilterChip('Semua', null),
                ...games.map((game) => _buildFilterChip(
                    game.name, game.id)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Consumer<ServiceProvider>(
              builder: (context, sp, _) {
                var services = sp.services;
                if (_selectedGameId != null) {
                  services = services
                      .where((s) => s.gameId == _selectedGameId)
                      .toList();
                }
                if (_searchController.text.isNotEmpty) {
                  services = services
                      .where((s) => s.name
                          .toLowerCase()
                          .contains(_searchController.text.toLowerCase()))
                      .toList();
                }

                if (services.isEmpty) {
                  return const Center(
                    child: Text('Tidak ada layanan ditemukan',
                        style: TextStyle(color: AppTheme.textSecondary)),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];
                    final game = DataService.getGameById(service.gameId);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        title: Text(
                          service.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (service.description != null)
                              Text(
                                service.description!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 12),
                              ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                if (game != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppTheme.surfaceLight,
                                      borderRadius:
                                          BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      game.name,
                                      style: const TextStyle(
                                          fontSize: 10,
                                          color:
                                              AppTheme.textSecondary),
                                    ),
                                  ),
                                if (service.estimatedDuration !=
                                    null) ...[
                                  const SizedBox(width: 8),
                                  Text(
                                    service.estimatedDuration!,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.textMuted,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (service.hasDiscount)
                              Text(
                                Helpers.formatCurrency(service.price),
                                style: const TextStyle(
                                  decoration:
                                      TextDecoration.lineThrough,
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
                            context, '/services/${service.slug}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int? gameId) {
    final isSelected = _selectedGameId == gameId;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => setState(() => _selectedGameId = gameId),
        selectedColor: AppTheme.primaryColor.withAlpha(40),
        labelStyle: TextStyle(
          color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
