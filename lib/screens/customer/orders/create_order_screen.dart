import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/helpers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/customer_provider.dart';
import '../../../providers/service_provider.dart';
import '../../../providers/game_provider.dart';
import '../../../services/data_service.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _uidController = TextEditingController();
  final _serverController = TextEditingController();
  final _notesController = TextEditingController();

  int? _selectedServiceId;
  int? _selectedJockeyId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GameProvider>().loadGames();
      context.read<ServiceProvider>().loadServices();
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _uidController.dispose();
    _serverController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitOrder() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedServiceId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih layanan terlebih dahulu'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    final auth = context.read<AuthProvider>();
    final cp = context.read<CustomerProvider>();
    final user = auth.currentUser;
    if (user == null) return;

    final service = DataService.getServiceById(_selectedServiceId!);
    if (service == null) return;

    cp.createOrder(
      customerId: user.id,
      gameId: service.gameId,
      serviceId: service.id,
      jockeyId: _selectedJockeyId,
      gameUsername: _usernameController.text.trim(),
      gamePassword: _passwordController.text.trim(),
      gameUid: _uidController.text.trim(),
      gameServer: _serverController.text.trim(),
      notes: _notesController.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesanan berhasil dibuat!'),
        backgroundColor: AppTheme.successColor,
      ),
    );
    Navigator.pushNamedAndRemoveUntil(
        context, '/customer/orders', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Pesanan')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Layanan',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Consumer<ServiceProvider>(
                builder: (context, sp, _) {
                  final services = sp.services;
                  return DropdownButtonFormField<int>(
                    initialValue: _selectedServiceId,
                    decoration: const InputDecoration(
                      labelText: 'Layanan',
                      prefixIcon: Icon(Icons.miscellaneous_services),
                    ),
                    items: services.map((s) {
                      return DropdownMenuItem(
                        value: s.id,
                        child: Text(
                          '${s.name} - ${Helpers.formatCurrency(s.discountedPrice)}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      );
                    }).toList(),
                    onChanged: (v) =>
                        setState(() => _selectedServiceId = v),
                    validator: (v) =>
                        v == null ? 'Pilih layanan' : null,
                  );
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Pilih Joki (Opsional)',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Consumer<GameProvider>(
                builder: (context, gp, _) {
                  final jockeys = DataService.getJockeys();
                  return DropdownButtonFormField<int>(
                    initialValue: _selectedJockeyId,
                    decoration: const InputDecoration(
                      labelText: 'Joki',
                      prefixIcon: Icon(Icons.person),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('Acak (Otomatis)',
                            style: TextStyle(fontSize: 13)),
                      ),
                      ...jockeys.map((j) {
                        return DropdownMenuItem(
                          value: j.id,
                          child: Text(j.name,
                              style: const TextStyle(fontSize: 13)),
                        );
                      }),
                    ],
                    onChanged: (v) =>
                        setState(() => _selectedJockeyId = v),
                  );
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Info Akun Game',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username Game',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (v) =>
                    (v?.isEmpty ?? true) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password Game',
                  prefixIcon: Icon(Icons.lock_outlined),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _uidController,
                decoration: const InputDecoration(
                  labelText: 'UID Game',
                  prefixIcon: Icon(Icons.numbers),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _serverController,
                decoration: const InputDecoration(
                  labelText: 'Server',
                  prefixIcon: Icon(Icons.dns),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Catatan (opsional)',
                  prefixIcon: Icon(Icons.notes),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitOrder,
                  child: const Text('Buat Pesanan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
