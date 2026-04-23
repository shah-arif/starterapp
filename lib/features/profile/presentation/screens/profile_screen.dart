import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterapp/core/utils/extensions.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.value;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigate to edit profile
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          children: [
            const SizedBox(height: AppConstants.paddingLarge),
            CircleAvatar(
              radius: 60,
              backgroundImage: user?.photoUrl != null
                  ? NetworkImage(user!.photoUrl!)
                  : null,
              child: user?.photoUrl == null
                  ? Text(
                      user?.name.substring(0, 1).toUpperCase() ?? 'U',
                      style: const TextStyle(fontSize: 48),
                    )
                  : null,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              user?.name ?? 'User Name',
              style: context.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              user?.email ?? 'email@example.com',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: AppConstants.paddingXLarge),
            _buildInfoCard(
              context,
              title: 'Personal Information',
              items: [
                _InfoItem(icon: Icons.person, label: 'Name', value: user?.name ?? 'N/A'),
                _InfoItem(icon: Icons.email, label: 'Email', value: user?.email ?? 'N/A'),
                _InfoItem(icon: Icons.cake, label: 'Member Since', value: user?.createdAt.format('MMM dd, yyyy') ?? 'N/A'),
              ],
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            _buildInfoCard(
              context,
              title: 'Account Settings',
              items: [
                _InfoItem(icon: Icons.lock, label: 'Change Password', isButton: true),
                _InfoItem(icon: Icons.security, label: 'Privacy Settings', isButton: true),
                _InfoItem(icon: Icons.notifications, label: 'Notification Settings', isButton: true),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoCard(
    BuildContext context, {
    required String title,
    required List<_InfoItem> items,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textTheme.titleLarge,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            ...items.map((item) => _buildInfoTile(context, item)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoTile(BuildContext context, _InfoItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall),
      child: Row(
        children: [
          Icon(item.icon, size: 24),
          const SizedBox(width: AppConstants.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (item.value != null)
                  Text(
                    item.value!,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
              ],
            ),
          ),
          if (item.isButton) const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String? value;
  final bool isButton;
  
  _InfoItem({
    required this.icon,
    required this.label,
    this.value,
    this.isButton = false,
  });
}