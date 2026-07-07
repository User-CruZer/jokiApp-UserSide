import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/data_service.dart';

class CompanyProfileScreen extends StatelessWidget {
  const CompanyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final company = DataService.getCompanyInfo();

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Kami')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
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
                  const Text(
                    'JasaJoki',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    company.tagline,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tentang Kami',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    company.description,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      height: 1.6,
                      fontSize: 14,
                    ),
                  ),
                  if (company.vision != null) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Visi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            const Icon(Icons.visibility,
                                color: AppTheme.primaryColor),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(company.vision!),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (company.mission != null) ...[
                    const SizedBox(height: 16),
                    const Text(
                      'Misi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...company.mission!
                        .split('\n')
                        .map((m) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    const Icon(Icons.check_circle,
                                        color: AppTheme.successColor,
                                        size: 20),
                                    const SizedBox(width: 12),
                                    Expanded(child: Text(m)),
                                  ],
                                ),
                              ),
                            )),
                  ],
                  const SizedBox(height: 24),
                  const Text(
                    'Kontak',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        _contactItem(Icons.email, 'Email', company.email),
                        _contactItem(Icons.phone, 'Telepon', company.phone),
                        if (company.whatsapp != null)
                          _contactItem(Icons.chat,
                              'WhatsApp', company.whatsapp!),
                        if (company.address != null)
                          _contactItem(
                              Icons.location_on, 'Alamat', company.address!),
                      ],
                    ),
                  ),
                  if (company.instagram != null ||
                      company.twitter != null ||
                      company.discord != null) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Media Sosial',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Column(
                        children: [
                          if (company.instagram != null)
                            _contactItem(Icons.camera_alt,
                                'Instagram', '@${company.instagram}'),
                          if (company.twitter != null)
                            _contactItem(Icons.alternate_email,
                                'Twitter', '@${company.twitter}'),
                          if (company.discord != null)
                            _contactItem(Icons.headset_mic,
                                'Discord', company.discord!),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactItem(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(label, style: const TextStyle(fontSize: 12)),
      subtitle: Text(value),
    );
  }
}
