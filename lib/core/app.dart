import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../providers/theme_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/business/add_listing_screen.dart';
import '../screens/business/business_dashboard_screen.dart';
import '../screens/business/edit_listing_screen.dart';
import '../screens/cart/checkout_screen.dart';
import '../screens/explore/explore_map_screen.dart';
import '../screens/main_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/orders/order_detail_screen.dart';
import '../screens/payment/payment_success_screen.dart';
import '../screens/restaurant/restaurant_detail_screen.dart';
import '../screens/splash_screen.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';
import 'transitions/page_transitions.dart';

class ReEatApp extends StatelessWidget {
  const ReEatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          title: 'RE-EAT',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeProvider.themeMode,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: _onGenerateRoute,
        );
      },
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case AppRoutes.splash:
        page = const SplashScreen();
      case AppRoutes.onboarding:
        page = const OnboardingScreen();
      case AppRoutes.login:
        page = const LoginScreen();
      case AppRoutes.register:
        page = const RegisterScreen();
      case AppRoutes.main:
        page = const MainShell();
      case AppRoutes.checkout:
        page = const CheckoutScreen();
      case AppRoutes.paymentSuccess:
        final orderIds = settings.arguments as List<String>?;
        page = PaymentSuccessScreen(orderIds: orderIds);
      case AppRoutes.restaurantDetail:
        final restId = settings.arguments as String?;
        page = RestaurantDetailScreen(restaurantId: restId ?? '');
      case AppRoutes.orderDetail:
        final orderId = settings.arguments as String?;
        page = OrderDetailScreen(orderId: orderId ?? '');
      case AppRoutes.exploreMap:
        page = const ExploreMapScreen();
      case AppRoutes.businessDashboard:
        page = const BusinessDashboardScreen();
      case AppRoutes.addListing:
        page = const AddListingScreen();
      case AppRoutes.editListing:
        final id = settings.arguments as String?;
        page = EditListingScreen(listingId: id ?? '');
      default:
        page = const SplashScreen();
    }

    if (settings.name == AppRoutes.checkout ||
        settings.name == AppRoutes.orderDetail ||
        settings.name == AppRoutes.restaurantDetail) {
      return PageTransitions.slideUp(page, settings: settings);
    }
    return PageTransitions.fade(page, settings: settings);
  }
}

class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: child,
    );
  }
}
