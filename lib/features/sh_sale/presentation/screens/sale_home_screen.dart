import 'package:flutter/material.dart';
import 'package:starterapp/core/theme/app_colors.dart';

class SaleHomeScreen extends StatelessWidget {
  const SaleHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SH Sale')),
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
              // context.push(RouteConstants.saleDashboard);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.shopping_cart,
            title: 'New Wholesale',
            onTap: () {
              // context.push(RouteConstants.wholesaleBooking);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.inventory,
            title: 'Orders',
            onTap: () {
              // context.push(RouteConstants.wholesaleOrders);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.event_seat,
            title: 'Seat Selection',
            onTap: () {
              // context.push(RouteConstants.seatSelection);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.analytics,
            title: 'Analytics',
            onTap: () {
              // context.push(RouteConstants.bookingAnalytics);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.assessment,
            title: 'Reports',
            onTap: () {
              // context.push(RouteConstants.saleReports);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.percent,
            title: 'Commission',
            onTap: () {
              // context.push(RouteConstants.commission);
            },
          ),
          _buildModuleCard(
            context,
            icon: Icons.inventory_2,
            title: 'Inventory',
            onTap: () {
              // context.push(RouteConstants.inventory);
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
