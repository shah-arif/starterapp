import 'package:flutter/material.dart';
import 'package:starterapp/core/theme/app_colors.dart';

class CashHomeScreen extends StatelessWidget {
  const CashHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SH Cash')),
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
              // context.push(RouteConstants.cashDashboard);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.account_balance_wallet,
            title: 'Balance',
            onTap: () {
              // context.push(RouteConstants.cashBalance);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.add_circle,
            title: 'Earn Points',
            onTap: () {
              // context.push(RouteConstants.earnPoints);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.redeem,
            title: 'Redeem',
            onTap: () {
              // context.push(RouteConstants.redeemPoints);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.card_giftcard,
            title: 'Rewards',
            onTap: () {
              // context.push(RouteConstants.rewardsCatalog);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.swap_horiz,
            title: 'Transfer',
            onTap: () {
              // context.push(RouteConstants.pointTransfer);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.person_add,
            title: 'Referral',
            onTap: () {
              // context.push(RouteConstants.referralPoints);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.receipt_long,
            title: 'Statements',
            onTap: () {
              // context.push(RouteConstants.cashStatements);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.emoji_events,
            title: 'Loyalty Tier',
            onTap: () {
              // context.push(RouteConstants.loyaltyLevel);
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
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
