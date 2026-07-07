import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'screens/home/home_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/games/games_list_screen.dart';
import 'screens/games/game_detail_screen.dart';
import 'screens/services/services_list_screen.dart';
import 'screens/services/service_detail_screen.dart';
import 'screens/jockeys/jockeys_list_screen.dart';
import 'screens/jockeys/jockey_profile_screen.dart';
import 'screens/profile/profile_edit_screen.dart';
import 'screens/company_profile/company_profile_screen.dart';
import 'screens/customer/customer_dashboard_screen.dart';
import 'screens/customer/cart/cart_screen.dart';
import 'screens/customer/cart/checkout_screen.dart';
import 'screens/customer/orders/customer_orders_screen.dart';
import 'screens/customer/orders/customer_order_detail_screen.dart';
import 'screens/customer/orders/create_order_screen.dart';
import 'screens/customer/orders/review_order_screen.dart';
import 'screens/customer/reviews/my_reviews_screen.dart';

class JasaJokiApp extends StatelessWidget {
  const JasaJokiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JasaJoki',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AppShell(),
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route? _onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '/');

    switch (uri.path) {
      case '/login':
        return MaterialPageRoute(
            builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(
            builder: (_) => const RegisterScreen());
      case '/home':
        return MaterialPageRoute(
            builder: (_) => const HomeScreen());

      case '/games':
        return MaterialPageRoute(
            builder: (_) => const GamesListScreen());
      case '/services':
        return MaterialPageRoute(
            builder: (_) => const ServicesListScreen());
      case '/jockeys':
        return MaterialPageRoute(
            builder: (_) => const JockeysListScreen());
      case '/profile':
        return MaterialPageRoute(
            builder: (_) => const ProfileEditScreen());
      case '/company-profile':
        return MaterialPageRoute(
            builder: (_) => const CompanyProfileScreen());

      case '/customer/dashboard':
        return MaterialPageRoute(
            builder: (_) => const CustomerDashboardScreen());
      case '/customer/orders':
        return MaterialPageRoute(
            builder: (_) => const CustomerOrdersScreen());
      case '/customer/cart':
        return MaterialPageRoute(
            builder: (_) => const CartScreen());
      case '/customer/cart/checkout':
        return MaterialPageRoute(
            builder: (_) => const CheckoutScreen());
      case '/customer/create-order':
        return MaterialPageRoute(
            builder: (_) => const CreateOrderScreen());
      case '/customer/my-reviews':
        return MaterialPageRoute(
            builder: (_) => const MyReviewsScreen());
      case '/customer/review-order':
        return MaterialPageRoute(
            builder: (_) => const ReviewOrderScreen());

      default:
        if (uri.pathSegments.length == 2) {
          final param = uri.pathSegments[1];

          if (uri.pathSegments[0] == 'games') {
            return MaterialPageRoute(
                builder: (_) =>
                    GameDetailScreen(slug: param));
          }
          if (uri.pathSegments[0] == 'services') {
            return MaterialPageRoute(
                builder: (_) =>
                    ServiceDetailScreen(slug: param));
          }
          if (uri.pathSegments[0] == 'jockeys') {
            final userId = int.tryParse(param) ?? 0;
            return MaterialPageRoute(
                builder: (_) =>
                    JockeyProfileScreen(userId: userId));
          }
          if (uri.pathSegments[0] == 'customer' &&
              uri.pathSegments[1] == 'orders') {
            return MaterialPageRoute(
                builder: (_) =>
                    const CustomerOrdersScreen());
          }
        }
        if (uri.pathSegments.length == 3 &&
            uri.pathSegments[0] == 'customer' &&
            uri.pathSegments[1] == 'orders') {
          final orderId = int.tryParse(uri.pathSegments[2]) ?? 0;
          return MaterialPageRoute(
              builder: (_) => CustomerOrderDetailScreen(
                  orderId: orderId));
        }

        return MaterialPageRoute(
            builder: (_) => const HomeScreen());
    }
  }
}

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        if (auth.isLoggedIn && auth.currentUser!.isCustomer) {
          return const CustomerDashboardScreen();
        }
        return const HomeScreen();
      },
    );
  }
}
