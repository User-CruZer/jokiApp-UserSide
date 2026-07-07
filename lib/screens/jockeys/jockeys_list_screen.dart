import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../services/data_service.dart';
import '../../widgets/common/status_badge.dart';

class JockeysListScreen extends StatefulWidget {
  const JockeysListScreen({super.key});

  @override
  State<JockeysListScreen> createState() => _JockeysListScreenState();
}

class _JockeysListScreenState extends State<JockeysListScreen> {
  String _filterStatus = 'all';

  @override
  Widget build(BuildContext context) {
    var jockeys = DataService.getJockeys();
    if (_filterStatus != 'all') {
      jockeys =
          jockeys.where((j) => j.status == _filterStatus).toList();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Joki')),
      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildFilterChip('Semua', 'all'),
                _buildFilterChip('Tersedia', 'active'),
                _buildFilterChip('Sibuk', 'busy'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: jockeys.isEmpty
                ? const Center(
                    child: Text('Tidak ada joki ditemukan',
                        style: TextStyle(color: AppTheme.textSecondary)),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: jockeys.length,
                    itemBuilder: (context, index) {
                      final jockey = jockeys[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor:
                                AppTheme.primaryColor.withAlpha(40),
                            child: Text(
                              Helpers.initials(jockey.name),
                              style: const TextStyle(
                                  color: AppTheme.primaryColor),
                            ),
                          ),
                          title: Text(
                            jockey.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            DataService.getProfileByUserId(jockey.id)?.bio ?? '',
                            style: const TextStyle(fontSize: 12),
                          ),
                          trailing: StatusBadge(status: jockey.status),
                          onTap: () => Navigator.pushNamed(
                              context, '/jockeys/${jockey.id}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _filterStatus == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => setState(() => _filterStatus = value),
        selectedColor: AppTheme.primaryColor.withAlpha(40),
        labelStyle: TextStyle(
          color: isSelected
              ? AppTheme.primaryColor
              : AppTheme.textSecondary,
          fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
