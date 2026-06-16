import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'theme/app_theme.dart';
import 'providers/app_provider.dart';
import 'data/models/product.dart';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/main_screen.dart';
import 'screens/product_listing_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/address_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/order_success_screen.dart';
import 'screens/order_history_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Firebase
  await Firebase.initializeApp();

  // ✅ System UI styling
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // ✅ Run your actual app
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const GlowCartApp(),
    ),
  );
}

class GlowCartApp extends StatelessWidget {
  const GlowCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return MaterialApp(
      title: 'GlowCart',
      debugShowCheckedModeBanner: false,
      theme: GlowCartTheme.lightTheme,
      darkTheme: GlowCartTheme.darkTheme,
      themeMode: provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      initialRoute: '/',

      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/main': (_) => const MainScreen(),
        '/address': (_) => const AddressScreen(),
        '/payment': (_) => const PaymentScreen(),
        '/order-success': (_) => const OrderSuccessScreen(),
        '/order-history': (_) => const OrderHistoryScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/product-listing') {
          final category = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => ProductListingScreen(category: category),
          );
        }

        if (settings.name == '/product-detail') {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          );
        }

        return null;
      },
    );
  }
}