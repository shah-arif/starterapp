import 'package:flutter/material.dart';
import 'package:starterapp/core/theme/app_colors.dart';

class LauncherHomeScreen extends StatelessWidget {
  const LauncherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SH Lancer')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildModuleCard(
            context,
            icon: Icons.dashboard,
            title: 'Dashboard',
            onTap: () {
              // context.push(RouteConstants.launcherDashboard);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.add_a_photo,
            title: 'Create Content',
            onTap: () {
              // context.push(RouteConstants.contentCreation);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.video_library,
            title: 'My Content',
            onTap: () {
              // context.push(RouteConstants.myContent);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.campaign,
            title: 'Campaigns',
            onTap: () {
              // context.push(RouteConstants.campaignList);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.share,
            title: 'Share Links',
            onTap: () {
              // context.push(RouteConstants.shareLinks);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.attach_money,
            title: 'Earnings',
            onTap: () {
              // context.push(RouteConstants.earnings);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.account_balance,
            title: 'Withdraw',
            onTap: () {
              // context.push(RouteConstants.withdrawal);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.leaderboard,
            title: 'Leaderboard',
            onTap: () {
              // context.push(RouteConstants.leaderboard);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
