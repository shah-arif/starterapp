import 'package:flutter/material.dart';
import 'package:starterapp/core/widgets/app_menu_grid_icon.dart';

class WalletHomeScreen extends StatelessWidget {
  const WalletHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SH Wallet')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          AppMenuGridIcon(
            icon: Icons.account_balance_wallet,
            title: 'Current Balance',
            onTap: () {
              // context.push(RouteConstants.currentBalance);
            },
          ),
          AppMenuGridIcon(
            icon: Icons.add_circle,
            title: 'Deposit',
            onTap: () {
              // context.push(RouteConstants.deposit);
            },
          ),
          AppMenuGridIcon(
            icon: Icons.remove_circle,
            title: 'Withdraw',
            onTap: () {
              // context.push(RouteConstants.withdraw);
            },
          ),
          AppMenuGridIcon(
            icon: Icons.send,
            title: 'Transfer',
            onTap: () {
              // context.push(RouteConstants.transfer);
            },
          ),
          AppMenuGridIcon(
            icon: Icons.call_received,
            title: 'Received',
            onTap: () {
              // context.push(RouteConstants.received);
            },
          ),
          AppMenuGridIcon(
            icon: Icons.history,
            title: 'Wallet History',
            onTap: () {
              // context.push(RouteConstants.walletHistory);
            },
          ),
        ],
      ),
    );
  }
}
