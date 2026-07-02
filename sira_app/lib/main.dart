import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/api_service.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/order_confirmation_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/provider_management_screen.dart';
import 'screens/subscription_management_screen.dart';
import 'screens/route_map_screen.dart';
import 'screens/supplier_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ApiService().initialize();
  runApp(const SiraApp());
}

class SiraApp extends StatelessWidget {
  const SiraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        title: 'SIRA',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case '/login':
              return MaterialPageRoute(builder: (_) => const LoginScreen());
            case '/otp':
              return MaterialPageRoute(builder: (_) => const OtpScreen());
            case '/home':
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case '/product':
              final productId = settings.arguments as int;
              return MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: productId));
            case '/cart':
              return MaterialPageRoute(builder: (_) => const CartScreen());
            case '/order-confirmation':
              return MaterialPageRoute(builder: (_) => const OrderConfirmationScreen());
            case '/order-tracking':
              final orderId = settings.arguments as String?;
              return MaterialPageRoute(builder: (_) => OrderTrackingScreen(orderId: orderId));
            case '/admin':
              return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
            case '/providers':
              final providerId = settings.arguments as int?;
              return MaterialPageRoute(builder: (_) => ProviderManagementScreen(providerId: providerId));
            case '/subscriptions':
              return MaterialPageRoute(builder: (_) => const SubscriptionManagementScreen());
            case '/route-map':
              return MaterialPageRoute(builder: (_) => const RouteMapScreen());
            case '/supplier-dashboard':
              final supplierId = settings.arguments as int? ?? 1;
              return MaterialPageRoute(builder: (_) => SupplierDashboardScreen(supplierId: supplierId));
            default:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
