// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import '../constants/route_constants.dart';
// import '../theme/app_colors.dart';

// class MainShell extends StatefulWidget {
//   final Widget child;

//   const MainShell({super.key, required this.child});

//   @override
//   State<MainShell> createState() => _MainShellState();
// }

// class _MainShellState extends State<MainShell> {
//   int _getCurrentIndex(BuildContext context) {
//     final location = GoRouterState.of(context).matchedLocation;

//     if (location.startsWith('/member')) return 1;
//     if (location.startsWith('/wallet')) return 2;
//     if (location.startsWith('/profile')) return 3;
//     return 0; // dashboard
//   }

//   void _onItemTapped(int index) {
//     switch (index) {
//       case 0:
//         context.go(RouteConstants.dashboard);
//         break;
//       case 1:
//         context.go(RouteConstants.memberHome);
//         break;
//       case 2:
//         context.go(RouteConstants.walletHome);
//         break;
//       case 3:
//         context.go(RouteConstants.profile);
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentIndex = _getCurrentIndex(context);

//     return Scaffold(
//       body: widget.child,
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         onTap: _onItemTapped,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: AppColors.primary,
//         unselectedItemColor: AppColors.grey500,
//         selectedFontSize: 12,
//         unselectedFontSize: 12,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.hotel), label: 'My Hostel'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.account_balance_wallet),
//             label: 'Wallet',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }

// class AdaptiveMainShell extends StatefulWidget {
//   final Widget child;

//   const AdaptiveMainShell({super.key, required this.child});

//   @override
//   State<AdaptiveMainShell> createState() => _AdaptiveMainShellState();
// }

// class _AdaptiveMainShellState extends State<AdaptiveMainShell> {
//   int _getCurrentIndex(BuildContext context) {
//     final location = GoRouterState.of(context).matchedLocation;

//     if (location.startsWith('/member')) return 1;
//     if (location.startsWith('/wallet')) return 2;
//     if (location.startsWith('/profile')) return 3;
//     return 0;
//   }

//   void _onItemTapped(int index) {
//     switch (index) {
//       case 0:
//         context.go(RouteConstants.dashboard);
//         break;
//       case 1:
//         context.go(RouteConstants.memberHome);
//         break;
//       case 2:
//         context.go(RouteConstants.cashHome);
//         break;
//       case 3:
//         context.go(RouteConstants.saleHome);
//         break;
//       case 4:
//         context.go(RouteConstants.launcherHome);
//         break;
//       case 5:
//         context.go(RouteConstants.walletHome);
//         break;
//       case 6:
//         context.go(RouteConstants.profile);
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentIndex = _getCurrentIndex(context);
//     final isWideScreen = MediaQuery.of(context).size.width >= 600;

//     if (isWideScreen) {
//       return Scaffold(
//         body: Row(
//           children: [
//             NavigationRail(
//               selectedIndex: currentIndex,
//               onDestinationSelected: _onItemTapped,
//               labelType: NavigationRailLabelType.all,
//               destinations: const [
//                 NavigationRailDestination(
//                   icon: Icon(Icons.dashboard),
//                   label: Text('Dashboard'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.people),
//                   label: Text('Member'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.monetization_on),
//                   label: Text('Cash'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.storefront),
//                   label: Text('Sale'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.rocket_launch),
//                   label: Text('Launcher'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.account_balance_wallet),
//                   label: Text('Wallet'),
//                 ),
//                 NavigationRailDestination(
//                   icon: Icon(Icons.person),
//                   label: Text('Profile'),
//                 ),
//               ],
//             ),
//             const VerticalDivider(thickness: 1, width: 1),
//             Expanded(child: widget.child),
//           ],
//         ),
//       );
//     }

//     return Scaffold(
//       body: widget.child,
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         onTap: _onItemTapped,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: AppColors.primary,
//         unselectedItemColor: AppColors.grey500,
//         selectedFontSize: 12,
//         unselectedFontSize: 12,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.dashboard),
//             label: 'Dashboard',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Member'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.monetization_on),
//             label: 'Cash',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.storefront), label: 'Sale'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.rocket_launch),
//             label: 'Launcher',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.account_balance_wallet),
//             label: 'Wallet',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }
