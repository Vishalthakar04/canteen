import 'package:canteen_app/features/admin/analytics/presentation/screens/analytics_screen.dart';
import 'package:canteen_app/features/admin/dashboard/presentation/screens/admin_dashboard_screen.dart';
import 'package:canteen_app/features/admin/menu_management/presentation/screens/menu_management_screen.dart';
import 'package:canteen_app/features/admin/notifications/presentation/screens/notification_settings_screen.dart';
import 'package:canteen_app/features/admin/shell/presentation/screens/admin_shell_screen.dart';
import 'package:canteen_app/features/user/auth/presentation/screens/login_screen.dart';
import 'package:canteen_app/features/user/auth/presentation/screens/profile_screen.dart';
import 'package:canteen_app/features/user/auth/presentation/screens/welcome_screen.dart';
import 'package:canteen_app/features/user/cart/presentation/screens/cart_screen.dart';
import 'package:canteen_app/features/user/checkout/presentation/screens/payment_screen.dart';
import 'package:canteen_app/features/user/checkout/presentation/screens/pickup_delivery_screen.dart';
import 'package:canteen_app/features/user/feedback/presentation/screens/feedback_screen.dart';
import 'package:canteen_app/features/user/home/presentation/screens/deals_screen.dart';
import 'package:canteen_app/features/user/home/presentation/screens/home_screen.dart';
import 'package:canteen_app/features/user/menu/presentation/screens/menu_browsing_screen.dart';
import 'package:canteen_app/features/user/orders/presentation/screens/order_history_screen.dart';
import 'package:canteen_app/features/user/orders/presentation/screens/order_tracking_screen.dart';
import 'package:canteen_app/features/user/rewards/presentation/screens/rewards_screen.dart';
import 'package:canteen_app/features/user/shell/presentation/screens/user_shell_screen.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Private navigator key
final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    // redirect: (BuildContext context, GoRouterState state) {
    //   final bool loggedIn = FirebaseAuth.instance.currentUser != null;
    //   final bool loggingIn = state.uri.toString() == '/' || state.uri.toString() == '/login';

    //   // If the user is not logged in and not on a login/welcome page, redirect them.
    //   if (!loggedIn && !loggingIn) {
    //     return '/';
    //   }
    //   // If the user is logged in and tries to go to a login/welcome page, redirect to home.
    //   if (loggedIn && loggingIn) {
    //     // TODO: Add logic here to check if the user is an admin or regular user
    //     // For now, it defaults to the user home screen.
    //     // if (userIsAdmin) return '/admin/dashboard';
    //     return '/home';
    //   }
    //   // No redirect needed.
    //   return null;
    // },
    routes: [
      // --- TOP-LEVEL ROUTES (no bottom nav bar) ---
      GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // --- USER SHELL ROUTE ---
      ShellRoute(
        builder: (context, state, child) => UserShellScreen(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
            routes: [
              GoRoute(
                path: 'deals',
                builder: (context, state) => const DealsScreen(),
              ),
              GoRoute(
                path: 'menu',
                builder: (context, state) => const MenuBrowsingScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/orders',
            builder: (context, state) => const OrderHistoryScreen(),
            routes: [
              GoRoute(
                path: 'tracking', // Example: /orders/tracking
                builder: (context, state) => const OrderTrackingScreen(),
              ),
              GoRoute(
                path: 'feedback',
                builder: (context, state) => const FeedbackScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartScreen(),
            routes: [
              GoRoute(
                path: 'pickup-options',
                builder: (context, state) => const PickupDeliveryScreen(),
              ),
              GoRoute(
                path: 'payment',
                builder: (context, state) => const PaymentScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'rewards',
                builder: (context, state) => const RewardsScreen(),
              ),
            ],
          ),
        ],
      ),

      // --- ADMIN SHELL ROUTE ---
      ShellRoute(
        builder: (context, state, child) => AdminShellScreen(child: child),
        routes: [
          GoRoute(
            path: '/admin/dashboard',
            builder: (context, state) => const AdminDashboardScreen(),
            routes: [
              GoRoute(
                path: 'notifications',
                builder: (context, state) => const NotificationSettingsScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/admin/orders',
            builder: (context, state) =>
                const Center(child: Text('Admin Orders Screen')), // Placeholder
          ),
          GoRoute(
            path: '/admin/analytics',
            builder: (context, state) => const AnalyticsScreen(),
          ),
          GoRoute(
            path: '/admin/menu',
            builder: (context, state) => const MenuManagementScreen(),
            routes: [
              GoRoute(
                path: 'edit-item', // Example: /admin/menu/edit-item
                builder: (context, state) =>
                    const Center(child: Text('Add/Edit Item Screen')),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
