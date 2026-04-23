import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/constants/route_constants.dart';
import 'package:starterapp/core/router/app_scaffold.dart';
import 'package:starterapp/features/auth/presentation/screens/login_screen.dart';
import 'package:starterapp/features/auth/presentation/screens/register_screen.dart';
import 'package:starterapp/features/dashboard/presentation/screens/main_dashboard_screen.dart';
import 'package:starterapp/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:starterapp/features/profile/presentation/screens/profile_screen.dart';
import 'package:starterapp/features/my_hostel/presentation/screens/activities/parking_history_screen.dart';
import 'package:starterapp/features/my_hostel/presentation/screens/my_hostel_screen.dart';
import 'package:starterapp/features/my_hostel/presentation/screens/product_screen.dart';
import 'package:starterapp/features/sh_wallet/presentation/screens/wallet_home_screen.dart';
import 'package:starterapp/features/splash/presentation/screens/splash_screen.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _myHostelNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'my-hostel',
);
final _walletNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'wallet');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

@Riverpod(keepAlive: true)
Raw<GoRouter> appRouter(Ref ref) {
  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      return null;
    },
    onException: (context, state, router) {
      router.go(RoutePaths.splash);
    },
    routes: [
      GoRoute(
        name: RouteNames.splash,
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: RouteNames.onboarding,
        path: RoutePaths.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        name: RouteNames.login,
        path: RoutePaths.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: RouteNames.register,
        path: RoutePaths.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.parkingHistoryNoBottomNav,
        name: RouteNames.parkingHistoryNoBottomNav,
        builder: (context, state) => const ParkingHistoryScreen(),
      ),

      // GoRoute(
      //   name: RouteNames.productList,
      //   path: RoutePaths.productList,
      //   builder: (context, state) => const ProductScreen(),
      // ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                name: RouteNames.home,
                path: RoutePaths.home,
                builder: (context, state) => const MainDashboardScreen(),
                routes: _homeRoutes,
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _myHostelNavigatorKey,
            routes: [
              GoRoute(
                name: RouteNames.myHostel,
                path: RoutePaths.myHostel,
                builder: (context, state) => const MyHostelScreen(),
                routes: _myHostelRoutes,
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _walletNavigatorKey,
            routes: [
              GoRoute(
                name: RouteNames.wallet,
                path: RoutePaths.wallet,
                builder: (context, state) => const WalletHomeScreen(),
                routes: _walletRoutes,
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                name: RouteNames.profile,
                path: RoutePaths.profile,
                builder: (context, state) => const ProfileScreen(),
                routes: _profileRoutes,
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

List<RouteBase> get _homeRoutes => [
  GoRoute(
    name: RouteNames.products,
    path: RoutePaths.products,
    builder: (context, state) => const ProductScreen(),
  ),
];
List<RouteBase> get _myHostelRoutes => [
  GoRoute(
    name: RouteNames.parkingHistory,
    path: RoutePaths.parkingHistory,
    builder: (context, state) => const ParkingHistoryScreen(),
  ),
];
List<RouteBase> get _walletRoutes => [];
List<RouteBase> get _profileRoutes => [];
// GoRoute(

// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:starterapp/features/auth/presentation/screens/login_screen.dart';
// import 'package:starterapp/features/auth/presentation/screens/register_screen.dart';
// import 'package:starterapp/features/dashboard/presentation/screens/main_dashboard_screen.dart';
// import 'package:starterapp/features/onboarding/presentation/screens/onboarding_screen.dart';
// import 'package:starterapp/features/profile/presentation/screens/profile_screen.dart';
// import 'package:starterapp/features/sh_cash/presentation/screens/cash_home_screen.dart';
// import 'package:starterapp/features/sh_launcher/presentation/screens/launcher_home_scree.dart';
// import 'package:starterapp/features/sh_member/presentation/screens/activities/quick_access_screen.dart';
// import 'package:starterapp/features/sh_member/presentation/screens/member_home_screen.dart';
// import 'package:starterapp/features/sh_member/presentation/screens/product_screen.dart';
// import 'package:starterapp/features/sh_sale/presentation/screens/sale_home_screen.dart';
// import 'package:starterapp/features/sh_wallet/presentation/screens/wallet_home_screen.dart';
// import 'package:starterapp/features/splash/presentation/screens/splash_screen.dart';
// import '../constants/route_constants.dart';
// import '../../features/auth/presentation/providers/auth_provider.dart';
// import 'shell_routes.dart';

// part 'app_router.g.dart';

// @riverpod
// GoRouter router(Ref ref) {
//   final authState = ref.watch(authProvider);

//   return GoRouter(
//     initialLocation: RouteConstants.dashboard,
//     debugLogDiagnostics: true,
//     // redirect: (context, state) {
//     //   final isAuth = authState.value != null;
//     //   final isLoading = authState.isLoading;

//     //   final location = state.matchedLocation;
//     //   final isGoingToSplash = location == RouteConstants.splash;
//     //   final isGoingToAuth = location.startsWith('/auth');
//     //   final isGoingToOnboarding = location == RouteConstants.onboarding;

//     //   // Wait for auth check
//     //   if (isLoading && !isGoingToSplash) {
//     //     return RouteConstants.splash;
//     //   }

//     //   // Redirect logged out users to login
//     //   if (!isAuth && !isGoingToAuth && !isGoingToOnboarding && !isGoingToSplash) {
//     //     return RouteConstants.login;
//     //   }

//     //   // Redirect logged in users away from auth pages
//     //   if (isAuth && (isGoingToAuth || isGoingToSplash)) {
//     //     return RouteConstants.dashboard;
//     //   }

//     //   return null;
//     // },
//     routes: [
//       // Auth Routes (No Shell)
//       GoRoute(
//         path: RouteConstants.splash,
//         builder: (context, state) => const SplashScreen(),
//       ),
//       GoRoute(
//         path: RouteConstants.onboarding,
//         builder: (context, state) => const OnboardingScreen(),
//       ),
//       GoRoute(
//         path: RouteConstants.login,
//         builder: (context, state) => const LoginScreen(),
//       ),
//       GoRoute(
//         path: RouteConstants.register,
//         builder: (context, state) => const RegisterScreen(),
//       ),
//       GoRoute(
//         path: RouteConstants.productList,
//         builder: (context, state) => const ProductScreen(),
//       ),
//       // GoRoute(
//       //   path: RouteConstants.forgotPassword,
//       //   builder: (context, state) => const ForgotPasswordScreen(),
//       // ),
//       // GoRoute(
//       //   path: RouteConstants.verifyOtp,
//       //   builder: (context, state) => const VerifyOtpScreen(),
//       // ),

//       // Main App with Bottom Navigation Shell
//       ShellRoute(
//         builder: (context, state, child) {
//           return MainShell(child: child);
//         },
//         routes: [
//           // Dashboard Tab
//           GoRoute(
//             path: RouteConstants.dashboard,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: MainDashboardScreen()),
//             routes: _dashboardRoutes,
//           ),

//           // SH Member Tab + Nested Routes
//           GoRoute(
//             path: RouteConstants.memberHome,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: MemberHomeScreen()),
//             routes: _memberRoutes,
//           ),

//           // SH Cash Tab + Nested Routes
//           GoRoute(
//             path: RouteConstants.cashHome,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: CashHomeScreen()),
//             routes: _cashRoutes,
//           ),

//           // SH Sale Tab + Nested Routes
//           GoRoute(
//             path: RouteConstants.saleHome,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: SaleHomeScreen()),
//             routes: _saleRoutes,
//           ),

//           // SH Launcher Tab + Nested Routes
//           GoRoute(
//             path: RouteConstants.launcherHome,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: LauncherHomeScreen()),
//             routes: _launcherRoutes,
//           ),

//           // SH Wallet Tab + Nested Routes
//           GoRoute(
//             path: RouteConstants.walletHome,
//             pageBuilder: (context, state) =>
//                 const NoTransitionPage(child: WalletHomeScreen()),
//             routes: _walletRoutes,
//           ),

//           // Common Routes (Accessible from anywhere)
//           GoRoute(
//             path: RouteConstants.profile,
//             builder: (context, state) => const ProfileScreen(),
//             routes: [
//               // GoRoute(
//               //   path: 'edit',
//               //   builder: (context, state) => const EditProfileScreen(),
//               // ),
//               // GoRoute(
//               //   path: 'change-password',
//               //   builder: (context, state) => const ChangePasswordScreen(),
//               // ),
//             ],
//           ),
//           // GoRoute(
//           //   path: RouteConstants.settings,
//           //   builder: (context, state) => const SettingsScreen(),
//           //   routes: [
//           //     GoRoute(
//           //       path: 'notifications',
//           //       builder: (context, state) => const NotificationSettingsScreen(),
//           //     ),
//           //     GoRoute(
//           //       path: 'privacy',
//           //       builder: (context, state) => const PrivacySettingsScreen(),
//           //     ),
//           //     GoRoute(
//           //       path: 'about',
//           //       builder: (context, state) => const AboutScreen(),
//           //     ),
//           //   ],
//           // ),
//           // GoRoute(
//           //   path: RouteConstants.notifications,
//           //   builder: (context, state) => const NotificationsScreen(),
//           // ),
//         ],
//       ),
//     ],
//     errorBuilder: (context, state) =>
//         ErrorScreen(error: state.error.toString()),
//   );
// }

// // ============================================================================
// // Member Module Routes
// // ============================================================================

// List<RouteBase> get _memberRoutes => [
//   GoRoute(
//     path: 'activities-quick-access',
//     builder: (context, state) => const MemberQuickAccessScreen(),
//   ),
//   // GoRoute(
//   //   path: 'dashboard',
//   //   builder: (context, state) => const MemberDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'profile',
//   //   builder: (context, state) => const MemberProfileScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'booking/create',
//   //   builder: (context, state) => const CreateBookingScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'booking/history',
//   //   builder: (context, state) => const BookingHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'booking/details/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return BookingDetailsScreen(bookingId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'bookings/current',
//   //   builder: (context, state) => const CurrentBookingsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'bookings/upcoming',
//   //   builder: (context, state) => const UpcomingBookingsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'stays/completed',
//   //   builder: (context, state) => const CompletedStaysScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'bookings/cancelled',
//   //   builder: (context, state) => const CancelledBookingsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'stay-history',
//   //   builder: (context, state) => const StayHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'documents',
//   //   builder: (context, state) => const MemberDocumentsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'preferences',
//   //   builder: (context, state) => const MemberPreferencesScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'reviews',
//   //   builder: (context, state) => const MemberReviewsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'rooms',
//   //   builder: (context, state) => const RoomSelectionScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'amenities',
//   //   builder: (context, state) => const AmenitiesScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'facilities',
//   //   builder: (context, state) => const FacilitiesScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'requests',
//   //   builder: (context, state) => const MemberRequestsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'notifications',
//   //   builder: (context, state) => const MemberNotificationsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'emergency-contacts',
//   //   builder: (context, state) => const EmergencyContactsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'settings',
//   //   builder: (context, state) => const MemberSettingsScreen(),
//   // ),
// ];

// // ============================================================================
// // Cash Module Routes
// // ============================================================================

// List<RouteBase> get _cashRoutes => [
//   // GoRoute(
//   //   path: 'dashboard',
//   //   builder: (context, state) => const CashDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'balance',
//   //   builder: (context, state) => const CashBalanceScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'earn',
//   //   builder: (context, state) => const EarnPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'redeem',
//   //   builder: (context, state) => const RedeemPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transactions',
//   //   builder: (context, state) => const CashTransactionHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transaction/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return TransactionDetailsScreen(transactionId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'rewards',
//   //   builder: (context, state) => const RewardsCatalogScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'reward/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return RewardDetailsScreen(rewardId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'my-rewards',
//   //   builder: (context, state) => const MyRewardsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'rewards/pending',
//   //   builder: (context, state) => const PendingRewardsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'rewards/redeemed',
//   //   builder: (context, state) => const RedeemedRewardsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'expired',
//   //   builder: (context, state) => const ExpiredPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transfer',
//   //   builder: (context, state) => const PointTransferScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transfer/history',
//   //   builder: (context, state) => const TransferHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'referral',
//   //   builder: (context, state) => const ReferralPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'booking-points',
//   //   builder: (context, state) => const BookingPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'bonus',
//   //   builder: (context, state) => const BonusPointsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'statements',
//   //   builder: (context, state) => const CashStatementsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'tiers',
//   //   builder: (context, state) => const TierBenefitsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'loyalty',
//   //   builder: (context, state) => const LoyaltyLevelScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'settings',
//   //   builder: (context, state) => const CashSettingsScreen(),
//   // ),
// ];

// // ============================================================================
// // Sale Module Routes
// // ============================================================================

// List<RouteBase> get _saleRoutes => [
//   // GoRoute(
//   //   path: 'dashboard',
//   //   builder: (context, state) => const SaleDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'wholesale/create',
//   //   builder: (context, state) => const WholesaleBookingScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'bulk/create',
//   //   builder: (context, state) => const BulkBookingScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'seats',
//   //   builder: (context, state) => const SeatSelectionScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'orders',
//   //   builder: (context, state) => const WholesaleOrdersScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'orders/active',
//   //   builder: (context, state) => const ActiveOrdersScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'orders/pending',
//   //   builder: (context, state) => const PendingOrdersScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'orders/completed',
//   //   builder: (context, state) => const CompletedOrdersScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'orders/cancelled',
//   //   builder: (context, state) => const CancelledOrdersScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'order/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return OrderDetailsScreen(orderId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'pricing',
//   //   builder: (context, state) => const PricingPlansScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'discounts',
//   //   builder: (context, state) => const DiscountManagementScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'commission',
//   //   builder: (context, state) => const CommissionScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'reports',
//   //   builder: (context, state) => const SaleReportsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'revenue',
//   //   builder: (context, state) => const RevenueReportsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'analytics',
//   //   builder: (context, state) => const BookingAnalyticsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'customers',
//   //   builder: (context, state) => const CustomerManagementScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'inventory',
//   //   builder: (context, state) => const InventoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'availability',
//   //   builder: (context, state) => const AvailabilityCalendarScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'quotation',
//   //   builder: (context, state) => const QuotationScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'invoice/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return InvoiceScreen(invoiceId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'payments',
//   //   builder: (context, state) => const PaymentTrackingScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'settings',
//   //   builder: (context, state) => const SaleSettingsScreen(),
//   // ),
// ];

// // ============================================================================
// // Launcher Module Routes
// // ============================================================================

// List<RouteBase> get _launcherRoutes => [
//   // GoRoute(
//   //   path: 'dashboard',
//   //   builder: (context, state) => const LauncherDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'content/create',
//   //   builder: (context, state) => const ContentCreationScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'video/upload',
//   //   builder: (context, state) => const VideoUploadScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'photo/upload',
//   //   builder: (context, state) => const PhotoUploadScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'content',
//   //   builder: (context, state) => const ContentLibraryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'content/my',
//   //   builder: (context, state) => const MyContentScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'content/published',
//   //   builder: (context, state) => const PublishedContentScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'content/drafts',
//   //   builder: (context, state) => const DraftContentScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'analytics',
//   //   builder: (context, state) => const ContentAnalyticsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'share',
//   //   builder: (context, state) => const ShareLinksScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'referral',
//   //   builder: (context, state) => const ReferralLinksScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'campaigns',
//   //   builder: (context, state) => const CampaignListScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'campaigns/active',
//   //   builder: (context, state) => const ActiveCampaignsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'campaign/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return CampaignDetailsScreen(campaignId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'earnings',
//   //   builder: (context, state) => const EarningsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'earnings/dashboard',
//   //   builder: (context, state) => const EarningsDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'earnings/history',
//   //   builder: (context, state) => const EarningHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'commission',
//   //   builder: (context, state) => const CommissionDetailsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'withdrawal',
//   //   builder: (context, state) => const WithdrawalScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'withdrawal/history',
//   //   builder: (context, state) => const WithdrawalHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'performance',
//   //   builder: (context, state) => const PerformanceMetricsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'leaderboard',
//   //   builder: (context, state) => const LeaderboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'settings',
//   //   builder: (context, state) => const LauncherSettingsScreen(),
//   // ),
// ];

// // ============================================================================
// // Wallet Module Routes
// // ============================================================================

// List<RouteBase> get _walletRoutes => [
//   // GoRoute(
//   //   path: 'dashboard',
//   //   builder: (context, state) => const WalletDashboardScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'balance',
//   //   builder: (context, state) => const WalletBalanceScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'add-money',
//   //   builder: (context, state) => const AddMoneyScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'send-money',
//   //   builder: (context, state) => const SendMoneyScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'payment',
//   //   builder: (context, state) => const PaymentScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transactions',
//   //   builder: (context, state) => const TransactionHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'transaction/:id',
//   //   builder: (context, state) {
//   //     final id = state.pathParameters['id']!;
//   //     return WalletTransactionDetailsScreen(transactionId: id);
//   //   },
//   // ),
//   // GoRoute(
//   //   path: 'payments/pending',
//   //   builder: (context, state) => const PendingPaymentsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'payments/completed',
//   //   builder: (context, state) => const CompletedPaymentsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'payments/failed',
//   //   builder: (context, state) => const FailedPaymentsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'refund',
//   //   builder: (context, state) => const RefundScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'refund/history',
//   //   builder: (context, state) => const RefundHistoryScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'payment-methods',
//   //   builder: (context, state) => const PaymentMethodsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'payment-methods/add',
//   //   builder: (context, state) => const AddPaymentMethodScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'bank-accounts',
//   //   builder: (context, state) => const BankAccountsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'cards',
//   //   builder: (context, state) => const CardsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'upi',
//   //   builder: (context, state) => const UpiScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'statements',
//   //   builder: (context, state) => const WalletStatementsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'auto-reload',
//   //   builder: (context, state) => const AutoReloadScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'limits',
//   //   builder: (context, state) => const PaymentLimitsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'security',
//   //   builder: (context, state) => const SecuritySettingsScreen(),
//   // ),
//   // GoRoute(
//   //   path: 'settings',
//   //   builder: (context, state) => const WalletSettingsScreen(),
//   // ),
// ];

// // ============================================================================
// // Dashboard Module Routes
// // ============================================================================
// List<RouteBase> get _dashboardRoutes => [
//   // GoRoute(
//   //   path: RouteConstants.productList,
//   //   builder: (context, state) => const ProductScreen(),
//   // ),
// ];

// class ErrorScreen extends StatelessWidget {
//   final String error;

//   const ErrorScreen({super.key, required this.error});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: .center,
//           children: [
//             Text('Error: $error'),
//             ElevatedButton(
//               onPressed: () {
//                 context.pop();
//               },
//               child: Text('Back'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
