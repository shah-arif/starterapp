import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starterapp/core/constants/route_constants.dart';

class MainDashboardScreen extends StatelessWidget {
  const MainDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomSafeArea = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      appBar: AppBar(
        title: const Text('SuperHostel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance_wallet),
            onPressed: () {
              // context.push(RouteConstants.walletHome);
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // context.push(RouteConstants.notifications);
            },
          ),
          const SizedBox(width: 8.0),
        ],
      ),
      drawer: _buildDrawer(context),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            // User Card
            _buildUserCard(),

            const SizedBox(height: 24),

            // Quick Access
            const Text(
              'Quick Access',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            _buildQuickAccessGrid(context),
            const SizedBox(height: 24),

            // Offer Campaign
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildOfferCard(context),
                  _buildOfferCardReferral(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(radius: 30, child: Icon(Icons.person, size: 35)),
                SizedBox(height: 8),
                Text(
                  'Abdullah',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  'abdullah@example.com',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('My Profile'),
            // onTap: () => context.push(RouteConstants.profile),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            // onTap: () => context.push(RouteConstants.settings),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const CircleAvatar(radius: 20, child: Icon(Icons.person, size: 25)),
            const SizedBox(width: 20),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Abdullah',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Occupied',
                    style: TextStyle(fontSize: 14, color: Colors.green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferCard(BuildContext context) {
    return Card(
      color: Colors.blue.shade700,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'LIMITED TIME',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '30% OFF',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'On whole sale program',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
            const SizedBox(height: 2),
            const Text(
              'Book before June 2026',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // context.push(RouteConstants.saleHome);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue.shade700,
              ),
              child: const Text('Book Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferCardReferral(BuildContext context) {
    return Card(
      color: Colors.orange.shade700,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'BIG OFFER',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '16% ++',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Commission on referrals',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
            const SizedBox(height: 2),
            const Text(
              'Now get 16% commission on referrals',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // context.push(RouteConstants.saleHome);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue.shade700,
              ),
              child: const Text('Refer Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAccessGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 12.0,
      mainAxisSpacing: 12.0,
      children: [
        _buildDashboardCard(
          Icons.people_alt,
          'SH Cash',
          // onTap: () => context.push(RouteConstants.cashHome),
        ),
        _buildDashboardCard(
          Icons.account_balance_wallet,
          'SH Wallet',
          // onTap: () => context.push(RouteConstants.walletHome),
        ),
        _buildDashboardCard(
          Icons.sell,
          'SH Sale',
          // onTap: () => context.push(RouteConstants.saleHome),
        ),
        _buildDashboardCard(
          Icons.work,
          'SH Lancer',
          // onTap: () => context.push(RouteConstants.launcherHome),
        ),
        _buildDashboardCard(
          Icons.people,
          'SH Member',
          // onTap: () => context.push(RouteConstants.memberHome),
        ),
        _buildDashboardCard(
          Icons.shopping_bag,
          'SH Shop',
          onTap: () => context.pushNamed(RouteNames.products),
        ),
        _buildDashboardCard(Icons.apartment, 'Hostels', onTap: () {}),
        _buildDashboardCard(Icons.article, 'Blog', onTap: () {}),
        _buildDashboardCard(Icons.support_agent, 'Support', onTap: () {}),
        _buildDashboardCard(Icons.announcement, 'Announcements', onTap: () {}),
        _buildDashboardCard(
          Icons.history,
          'Parking History',
          onTap: () {
            context.pushNamed(RouteNames.parkingHistoryNoBottomNav);
          },
        ),
      ],
    );
  }

  Widget _buildDashboardCard(IconData icon, String title, {Function? onTap}) {
    return Card(
      child: InkWell(
        onTap: onTap as void Function()?,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
