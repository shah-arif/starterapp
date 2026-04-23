import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starterapp/core/constants/route_constants.dart';
import 'package:starterapp/core/widgets/app_menu_grid_icon.dart';
import 'package:starterapp/core/widgets/custom_tab_bar.dart';

class MyHostelScreen extends StatelessWidget {
  const MyHostelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (BuildContext context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('SH Member'),
              bottom: CustomTabBar(
                controller: DefaultTabController.of(context),
                tabs: const [
                  CustomTab(icon: Icons.history, label: 'Activities'),
                  CustomTab(icon: Icons.send, label: 'My Requests'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _buildActivitiesGrid(context),
                _buildRequestsGrid(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivitiesGrid(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 4,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        AppMenuGridIcon(
          icon: Icons.history,
          title: 'Booking History',
          onTap: () {
            // context.push(RouteConstants.bookingHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.payment,
          title: 'Rent History',
          onTap: () {
            // context.push(RouteConstants.rentHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.card_giftcard,
          title: 'Package History',
          onTap: () {
            // context.push(RouteConstants.packageHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.bed,
          title: 'Bed History',
          onTap: () {
            // context.push(RouteConstants.bedHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.location_city,
          title: 'Branch History',
          onTap: () {
            // context.push(RouteConstants.branchHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.spa,
          title: 'Amenity History',
          onTap: () {
            // context.push(RouteConstants.amenityHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.cancel,
          title: 'Cancel History',
          onTap: () {
            // context.push(RouteConstants.cancelHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.check_circle,
          title: 'Checkout History',
          onTap: () {
            // context.push(RouteConstants.checkoutHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.restaurant,
          title: 'Meal History',
          onTap: () {
            // context.push(RouteConstants.mealHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.shopping_cart,
          title: 'Purchase History',
          onTap: () {
            // context.push(RouteConstants.purchaseHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.credit_card,
          title: 'Card History',
          onTap: () {
            // context.push(RouteConstants.cardHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.local_parking,
          title: 'Parking History',
          onTap: () {
            context.pushNamed(RouteNames.parkingHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.phone_android,
          title: 'Recharge History',
          onTap: () {
            // context.push(RouteConstants.rechargeHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.account_balance_wallet,
          title: 'Wallet Payment',
          onTap: () {
            // context.push(RouteConstants.walletPayment);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.confirmation_number,
          title: 'Number History',
          onTap: () {
            // context.push(RouteConstants.numberHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.report_problem,
          title: 'Complain History',
          onTap: () {
            // context.push(RouteConstants.complainHistory);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.feedback,
          title: 'Feedback History',
          onTap: () {
            // context.push(RouteConstants.feedbackHistory);
          },
        ),
      ],
    );
  }

  Widget _buildRequestsGrid(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 4,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        AppMenuGridIcon(
          icon: Icons.payment,
          title: 'Pay Due Rent',
          onTap: () {
            // context.push(RouteConstants.payDueRent);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.bed,
          title: 'Bed Change',
          onTap: () {
            // context.push(RouteConstants.bedChange);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.credit_card,
          title: 'Card Change',
          onTap: () {
            // context.push(RouteConstants.cardChange);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.location_city,
          title: 'Branch Change',
          onTap: () {
            // context.push(RouteConstants.branchChange);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.upgrade,
          title: 'Upgrade Package',
          onTap: () {
            // context.push(RouteConstants.upgradePackage);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.local_parking,
          title: 'Parking Request',
          onTap: () {
            // context.push(RouteConstants.parkingRequest);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.fastfood,
          title: 'Food Token',
          onTap: () {
            // context.push(RouteConstants.foodToken);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.rate_review,
          title: 'Food Review',
          onTap: () {
            // context.push(RouteConstants.foodReview);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.cancel,
          title: 'Cancel Request',
          onTap: () {
            // context.push(RouteConstants.cancelRequest);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.report_problem,
          title: 'Complain Submit',
          onTap: () {
            // context.push(RouteConstants.complainSubmit);
          },
        ),
        AppMenuGridIcon(
          icon: Icons.feedback,
          title: 'Feedback Submit',
          onTap: () {
            // context.push(RouteConstants.feedbackSubmit);
          },
        ),
      ],
    );
  }
}
