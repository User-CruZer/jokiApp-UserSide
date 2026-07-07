import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/helpers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/customer_provider.dart';
import '../../../widgets/common/status_badge.dart';
import '../../../widgets/common/empty_state.dart';

class CustomerOrdersScreen extends StatefulWidget {
  const CustomerOrdersScreen({super.key});

  @override
  State<CustomerOrdersScreen> createState() =>
      _CustomerOrdersScreenState();
}

class _CustomerOrdersScreenState extends State<CustomerOrdersScreen> {
  String _filterStatus = 'all';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthProvider>().currentUser;
      if (user != null) {
        context.read<CustomerProvider>().loadOrders(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesanan Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home_outlined),
            tooltip: 'Kembali ke Home',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context, '/home', (route) => false),
          ),
        ],
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, cp, _) {
          var orders = cp.orders;

          if (_filterStatus != 'all') {
            orders = orders
                .where((o) => o.status == _filterStatus)
                .toList();
          }

          return Column(
            children: [
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    _filterChip('Semua', 'all'),
                    _filterChip('Pending', 'pending'),
                    _filterChip('Proses', 'in_progress'),
                    _filterChip('Selesai', 'completed'),
                    _filterChip('Batal', 'cancelled'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: orders.isEmpty
                    ? const EmptyState(
                        icon: Icons.receipt_long_outlined,
                        title: 'Belum Ada Pesanan',
                        subtitle:
                            'Anda belum memiliki pesanan apapun',
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          final user = context
                              .read<AuthProvider>()
                              .currentUser;
                          if (user != null) {
                            cp.loadOrders(user.id);
                          }
                        },
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12),
                          itemCount: orders.length,
                          itemBuilder: (context, index) {
                            final order = orders[index];
                            return Card(
                              margin:
                                  const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                contentPadding:
                                    const EdgeInsets.all(12),
                                title: Text(
                                  order.orderCode,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Text(
                                      order.service?.name ?? '',
                                      style: const TextStyle(
                                          fontSize: 12),
                                    ),
                                    Text(
                                      Helpers.formatCurrency(
                                          order.total),
                                      style: const TextStyle(
                                        color: AppTheme.primaryColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    if (order.createdAt != null)
                                      Text(
                                        Helpers.formatDateTime(
                                            order.createdAt),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: AppTheme.textMuted,
                                        ),
                                      ),
                                  ],
                                ),
                                trailing: StatusBadge(
                                    status: order.status),
                                onTap: () => Navigator.pushNamed(
                                    context,
                                    '/customer/orders/${order.id}'),
                              ),
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _filterChip(String label, String value) {
    final isSelected = _filterStatus == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) =>
            setState(() => _filterStatus = value),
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
