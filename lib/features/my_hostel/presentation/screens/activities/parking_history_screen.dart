import 'package:flutter/material.dart';
import 'package:starterapp/core/widgets/app_searchable_dropdown.dart';
import 'package:starterapp/core/widgets/widgets.dart';

class ParkingHistoryScreen extends StatelessWidget {
  const ParkingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parking History')),
      body: Center(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const Text('Parking history details will be shown here.'),
                  const SizedBox(height: 16),
                  const AppCard(
                    child: Text(
                      ' parking record: 2024-05-01, 10:00 AM - 12:00 PM, Lot A',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    runSpacing: 5,
                    spacing: 5,
                    children: [
                      const AppBadge(label: ' Badge', dot: true),
                      const AppBadge(
                        label: ' Badge',
                        dot: true,
                        variant: AppBadgeVariant.success,
                      ),
                      const AppBadge(
                        label: ' Badge',
                        dot: true,
                        variant: AppBadgeVariant.error,
                      ),
                      const AppBadge(
                        label: ' Badge',
                        dot: true,
                        variant: AppBadgeVariant.info,
                      ),
                      const AppBadge(
                        label: ' Badge',
                        dot: true,
                        variant: AppBadgeVariant.neutral,
                      ),
                      const AppBadge(
                        label: ' Badge',
                        dot: true,
                        variant: AppBadgeVariant.warning,
                      ),
                      AppCountBadge(count: 2, child: Icon(Icons.ac_unit)),
                      AppFilterChip(
                        label: 'Label',
                        selected: true,
                        avatar: Icon(Icons.people),
                      ),
                      AppChipRow(options: const ['A', 'B', 'C'], selected: 'C'),
                      AppIconButton(icon: Icon(Icons.laptop)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    runSpacing: 5,
                    spacing: 5,
                    children: [
                      AppButton(
                        label: 'Button ',
                        onPressed: () {},
                        variant: AppButtonVariant.primary,
                      ),
                      AppButton(
                        label: 'Button ',
                        onPressed: () {},
                        variant: AppButtonVariant.danger,
                      ),
                      AppButton(
                        label: 'Button ',
                        onPressed: () {},
                        variant: AppButtonVariant.ghost,
                      ),
                      AppButton(
                        label: 'Button ',
                        onPressed: () {},
                        variant: AppButtonVariant.outline,
                      ),
                      AppButton(
                        label: 'Button ',
                        onPressed: () {},
                        variant: AppButtonVariant.secondary,
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: [
                      AppCard(child: const Text(' App Card')),
                      AppStatCard(
                        label: 'label',
                        value: '10',
                        icon: Icons.people,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  AppListCard(title: 'Title', subtitle: 'Subtitle'),
                  SizedBox(height: 16),
                  AppBannerCard(title: 'title', subtitle: 'subtitle'),
                  SizedBox(height: 16),
                  AppDialog(
                    title: ' Dialog',
                    content: const Text('This is an  dialog content.'),
                  ),
                  SizedBox(height: 16),
                  AppDropdown(
                    items: const [
                      DropdownMenuItem(
                        value: 'option1',
                        child: Text('Option 1'),
                      ),
                      DropdownMenuItem(
                        value: 'option2',
                        child: Text('Option 2'),
                      ),
                      DropdownMenuItem(
                        value: 'option3',
                        child: Text('Option 3'),
                      ),
                      DropdownMenuItem(
                        value: 'option4',
                        child: Text('Option 4'),
                      ),
                      DropdownMenuItem(
                        value: 'option5',
                        child: Text('Option 5'),
                      ),
                      DropdownMenuItem(
                        value: 'option6',
                        child: Text('Option 6'),
                      ),
                    ],
                    label: ' Dropdown',
                    onChanged: (value) => print('Selected: $value'),
                  ),
                  SizedBox(height: 16),
                  AppSearchableDropdown(
                    options: [
                      AppDropdownOption(label: 'Option 1', value: 'option1'),
                      AppDropdownOption(label: 'Option 2', value: 'option2'),
                      AppDropdownOption(label: 'Option 3', value: 'option3'),
                      AppDropdownOption(label: 'Option 4', value: 'option4'),
                      AppDropdownOption(label: 'Option 5', value: 'option5'),
                      AppDropdownOption(label: 'Option 6', value: 'option6'),
                    ],
                  ),
                  SizedBox(height: 16),
                  AppMultiSelectDropdown(
                    options: [
                      AppDropdownOption(label: 'Option 1', value: 'option1'),
                      AppDropdownOption(label: 'Option 2', value: 'option2'),
                      AppDropdownOption(label: 'Option 3', value: 'option3'),
                      AppDropdownOption(label: 'Option 4', value: 'option4'),
                      AppDropdownOption(label: 'Option 5', value: 'option5'),
                      AppDropdownOption(label: 'Option 6', value: 'option6'),
                    ],
                    enabled: true,
                    onChanged: (value) => print('Selected: $value'),
                    maxSelections: 2,
                  ),
                  SizedBox(height: 16),
                  AppRadioGroup(
                    options: [
                      AppRadioOption(label: 'Option 1', value: 'option1'),
                      AppRadioOption(label: 'Option 2', value: 'option2'),
                      AppRadioOption(label: 'Option 3', value: 'option3'),
                      AppRadioOption(label: 'Option 4', value: 'option4'),
                      AppRadioOption(label: 'Option 5', value: 'option5'),
                      AppRadioOption(label: 'Option 6', value: 'option6'),
                    ],
                    value: 'option1',
                    onChanged: (value) => print('Selected radio: $value'),
                  ),
                  SizedBox(height: 16),
                  AppDateField(
                    label: ' Date Field',
                    onChanged: (date) => print('Selected date: $date'),
                    value: DateTime.now(),
                  ),
                  SizedBox(height: 16),
                  AppAmountField(
                    label: ' Amount Field',
                    onChanged: (amount) => print('Entered amount: $amount'),
                    controller: TextEditingController(text: '100.00'),
                  ),
                  SizedBox(height: 16),
                  AppAvatar(
                    name: 'John Doe',
                    imageUrl: 'https://.com/avatar.jpg',
                  ),
                  SizedBox(height: 16),
                  AppAvatarGroup(
                    imageUrls: [
                      'https://.com/avatar1.jpg',
                      'https://.com/avatar2.jpg',
                      'https://.com/avatar3.jpg',
                      'https://.com/avatar4.jpg',
                      'https://.com/avatar5.jpg',
                      'https://.com/avatar6.jpg',
                    ],
                  ),
                  SizedBox(height: 16),
                  AppDivider(label: ' Divider'),
                  SizedBox(height: 16),
                  AppProgressBar(value: 0.2),
                  SizedBox(height: 16),
                  AppSwitchTile(
                    title: 'title',
                    value: true,
                    onChanged: (val) => print('Switch changed: $val'),
                  ),
                  SizedBox(height: 16),
                  AppInfoRow(label: 'Label', value: 'Value'),
                  SizedBox(height: 16),
                  AppStepIndicator(totalSteps: 10, currentStep: 2),
                  SizedBox(height: 16),
                  AppSectionHeader(
                    title: ' Section Header',
                    actionLabel: 'Action',
                  ),
                  SizedBox(height: 16),
                  AppAnimatedCounter(value: 12345),
                  SizedBox(height: 16),
                  AppPillTabBar(
                    tabs: ['Tab1', 'Tab2', 'Tab3'],
                    selectedIndex: 0,
                    onTabChanged: (index) => print('Selected tab: $index'),
                  ),
                  SizedBox(height: 16),
                  AppHeader(
                    title: ' Header',
                    leading: Icon(Icons.arrow_back),
                    actions: [Icon(Icons.search), Icon(Icons.more_vert)],
                    titleWidget: Text(' Header'),
                  ),
                  SizedBox(height: 16),
                  AppBottomNavBar(
                    items: [
                      AppNavItem(label: 'Home', icon: Icons.home),
                      AppNavItem(label: 'Search', icon: Icons.search),
                      AppNavItem(label: 'Profile', icon: Icons.person),
                      AppNavItem(label: 'Settings', icon: Icons.settings),
                      AppNavItem(label: 'Logout', icon: Icons.logout),
                    ],
                    currentIndex: 0,
                  ),
                  SizedBox(height: 16),
                  AppTextField(
                    controller: TextEditingController(text: ' Text Field'),
                    enabled: true,
                    label: ' Text Field',
                  ),
                  SizedBox(height: 16),
                  AppSearchField(
                    controller: TextEditingController(text: ' Search Field'),
                    hint: 'Search',
                  ),
                  SizedBox(height: 16),
                  AppOtpField(length: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
