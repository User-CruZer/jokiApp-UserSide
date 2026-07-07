import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/helpers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/customer_provider.dart';
import '../../../widgets/common/status_badge.dart';
import '../../../widgets/common/progress_bar.dart';

class CustomerOrderDetailScreen extends StatefulWidget {
  final int orderId;

  const CustomerOrderDetailScreen(
      {super.key, required this.orderId});

  @override
  State<CustomerOrderDetailScreen> createState() =>
      _CustomerOrderDetailScreenState();
}

class _CustomerOrderDetailScreenState
    extends State<CustomerOrderDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CustomerProvider>()
          .loadOrder(widget.orderId);
    });
  }

  void _cancelOrder() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        title: const Text('Batalkan Pesanan'),
        content: const Text(
            'Apakah Anda yakin ingin membatalkan pesanan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tidak'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              final auth =
                  context.read<AuthProvider>();
              final cp =
                  context.read<CustomerProvider>();
              cp.cancelOrder(
                widget.orderId,
                cancelledBy:
                    auth.currentUser?.id,
              );
              cp.loadOrder(widget.orderId);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.errorColor),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerProvider>(
      builder: (context, cp, _) {
        final order = cp.currentOrder;

        if (order == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Pesanan')),
            body: const Center(
                child: CircularProgressIndicator()),
          );
        }

        final progresses = cp.getProgresses(widget.orderId);

        return Scaffold(
          appBar: AppBar(title: Text('Pesanan ${order.orderCode}')),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              order.orderCode,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            StatusBadge(
                                status: order.status),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (progresses.isNotEmpty)
                          AppProgressBar(
                            percentage: progresses
                                .last.progressPercentage,
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Detail Layanan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        _detailRow(
                            'Layanan', order.service?.name ?? '-'),
                        _detailRow('Game',
                            order.game?.name ?? '-'),
                        _detailRow(
                          'Harga',
                          Helpers.formatCurrency(
                              order.price),
                        ),
                        _detailRow(
                          'Fee',
                          Helpers.formatCurrency(
                              order.fee),
                        ),
                        const Divider(),
                        _detailRow(
                          'Total',
                          Helpers.formatCurrency(
                              order.total),
                          isBold: true,
                        ),
                        if (order.estimatedTime != null)
                          _detailRow('Estimasi',
                              order.estimatedTime!),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Info Akun Game',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        if (order.gameUsername != null)
                          _detailRow('Username',
                              order.gameUsername!),
                        if (order.gamePassword != null &&
                            order.credentialVisible)
                          _detailRow('Password',
                              order.gamePassword!),
                        if (order.gameUid != null)
                          _detailRow(
                              'UID', order.gameUid!),
                        if (order.gameServer != null)
                          _detailRow('Server',
                              order.gameServer!),
                        if (order.notes != null)
                          _detailRow(
                              'Catatan', order.notes!),
                      ],
                    ),
                  ),
                ),
                if (order.jockey != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Joki',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            AppTheme.primaryColor
                                .withAlpha(40),
                        child: Text(
                          Helpers.initials(
                              order.jockey!.name),
                          style: const TextStyle(
                            color:
                                AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      title: Text(order.jockey!.name),
                      subtitle: Text(
                          order.jockey!.email),
                    ),
                  ),
                ],
                if (order.cancellationReason != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.errorColor
                          .withAlpha(15),
                      borderRadius:
                          BorderRadius.circular(8),
                      border: Border.all(
                          color: AppTheme.errorColor
                              .withAlpha(40)),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Alasan Pembatalan',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.errorColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order.cancellationReason!,
                          style: const TextStyle(
                            color: AppTheme.errorColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (progresses.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Progress',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...progresses.map((p) => Card(
                        margin:
                            const EdgeInsets.only(bottom: 4),
                        child: Padding(
                          padding:
                              const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    Text(
                                      p.description,
                                      style: const TextStyle(
                                          fontSize:
                                              13),
                                    ),
                                    Text(
                                      Helpers.timeAgo(
                                          p.createdAt ?? DateTime(2000)),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color:
                                            AppTheme.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${p.progressPercentage}%',
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  color: p.progressPercentage >=
                                          100
                                      ? AppTheme
                                          .successColor
                                      : AppTheme
                                          .primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ],
                if (order.status == 'confirmed' ||
                    order.status == 'pending') ...[
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _cancelOrder,
                      icon: const Icon(Icons.cancel),
                      label: const Text(
                          'Batalkan Pesanan'),
                      style:
                          OutlinedButton.styleFrom(
                        foregroundColor:
                            AppTheme.errorColor,
                        side: const BorderSide(
                            color:
                                AppTheme.errorColor),
                      ),
                    ),
                  ),
                ],
                if (order.status == 'completed') ...[
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(
                        context,
                        '/customer/review-order',
                        arguments: order,
                      ),
                      icon: const Icon(
                          Icons.rate_review),
                      label: const Text(
                          'Beri Ulasan'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value,
      {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: isBold
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: isBold ? 16 : 13,
                color: isBold
                    ? AppTheme.primaryColor
                    : AppTheme.textPrimary,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
