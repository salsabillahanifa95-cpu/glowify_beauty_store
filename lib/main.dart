import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// 🔥 PROVIDERS
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';

/// 🔥 SCREENS
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/order_history_screen.dart';

import 'screens/wishlist_screen.dart';

/// 🎨 THEME
import 'theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔥 SUPABASE INIT
  await Supabase.initialize(
    url: 'https://qpytspaukwsklddwqazp.supabase.co',

    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFweXRzcGF1a3dza2xkZHdxYXpwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc4ODkzNDgsImV4cCI6MjA5MzQ2NTM0OH0.913DjbCkQ1R0ss2iGcNMyfNqr5flHP52pH0BNcJjQ60',
  );

  runApp(
    DevicePreview(
      enabled: true,

      isToolbarVisible: false,

      defaultDevice: Devices.ios.iPhone13,

      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        /// 🛒 CART
        ChangeNotifierProvider(create: (_) => CartProvider()),

        /// ❤️ WISHLIST
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        /// 🔥 DEVICE PREVIEW
        useInheritedMediaQuery: true,

        locale: DevicePreview.locale(context),

        builder: DevicePreview.appBuilder,

        /// 🔥 TITLE
        title: 'Glowify Beauty Store',

        /// 🎨 THEME
        theme: AppTheme.lightTheme,

        darkTheme: AppTheme.darkTheme,

        themeMode: ThemeMode.system,

        /// 🚀 START
        initialRoute: '/login',

        /// 🔥 ROUTES
        routes: {
          '/login': (context) => const LoginScreen(),

          '/register': (context) => const RegisterScreen(),

          '/home': (context) => const HomeScreen(),

          '/checkout': (context) => const CheckoutScreen(),

          '/payment': (context) => const PaymentScreen(),

          '/profile': (context) => const ProfileScreen(),

          '/cart': (context) => const CartScreen(),

          '/wishlist': (context) => WishlistScreen(),

          '/history': (context) => const OrderHistoryScreen(),
        },
      ),
    );
  }
}
