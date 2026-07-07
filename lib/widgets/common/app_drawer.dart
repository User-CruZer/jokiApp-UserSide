import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';


class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final user = auth.currentUser;
        final isLoggedIn = auth.isLoggedIn;

        return Drawer(
          backgroundColor: AppTheme.surfaceColor,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: AppTheme.primaryColor),
                child: user != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.black26,
                            child: Text(
                              Helpers.initials(user.name),
                              style: const TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            user.name,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user.email,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    : const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'JasaJoki',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Partner Gaming Terpercaya',
                            style: TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
              ),
              if (isLoggedIn && user!.isCustomer) ...[
                _buildMenuItem(
                  context,
                  icon: Icons.home,
                  label: 'Home',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/home');
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.dashboard,
                  label: 'Dashboard',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/customer/dashboard');
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.shopping_bag,
                  label: 'Pesanan Saya',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/customer/orders');
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.shopping_cart,
                  label: 'Keranjang',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/customer/cart');
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.reviews,
                  label: 'Ulasan Saya',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/customer/my-reviews');
                  },
                ),
                const Divider(),
              ],
              _buildMenuHeader('JELAJAHI'),
              _buildMenuItem(
                context,
                icon: Icons.sports_esports,
                label: 'Games',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/games');
                },
              ),
              _buildMenuItem(
                context,
                icon: Icons.miscellaneous_services,
                label: 'Layanan',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/services');
                },
              ),
              _buildMenuItem(
                context,
                icon: Icons.person,
                label: 'Joki',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/jockeys');
                },
              ),
              _buildMenuItem(
                context,
                icon: Icons.info_outline,
                label: 'Tentang Kami',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/company-profile');
                },
              ),
              if (isLoggedIn) ...[
                const Divider(),
                _buildMenuItem(
                  context,
                  icon: Icons.person_outline,
                  label: 'Edit Profil',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.logout,
                  label: 'Keluar',
                  onTap: () {
                    Navigator.pop(context);
                    auth.logout();
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/home', (route) => false);
                  },
                  color: AppTheme.errorColor,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textMuted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppTheme.textSecondary, size: 20),
      title: Text(
        label,
        style: TextStyle(
          color: color ?? AppTheme.textPrimary,
          fontSize: 14,
        ),
      ),
      onTap: onTap,
      dense: true,
    );
  }
}
