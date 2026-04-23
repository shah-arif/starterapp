abstract final class RoutePaths {

  // ────────────────────────────────────────────────────────────────────────────────────
  // -->  Onboarding / Auth
  // ────────────────────────────────────────────────────────────────────────────────────
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyOtp = '/auth/verify-otp';

  // ────────────────────────────────────────────────────────────────────────────────────
  // -->  Shell root (StatefulShellRoute)
  // ────────────────────────────────────────────────────────────────────────────────────

  static const String home = '/home';
  static const String myHostel = '/my-hostel';
  static const String wallet = '/wallet';
  static const String profile = '/profile';


  // ──── Home sub-routes ───────────────────────────────────────────────────────────────
  static const String products = '$home/products';

  // ──── My Hostel sub-routes ──────────────────────────────────────────────────────────
  static const String parkingHistory = '$myHostel/parking-history';

  // ──── Wallet sub-routes ─────────────────────────────────────────────────────────────
  static const String quickAccess = '$wallet/quick-access';
  static const String currentBalance = '$wallet/current-balance';
  static const String deposit = '$wallet/deposit';
  static const String withdraw = '$wallet/withdraw';
  static const String transfer = '$wallet/transfer';
  static const String received = '$wallet/received';
  static const String walletHistory = '$wallet/wallet-history';

  // ──── Profile sub routes ────────────────────────────────────────────────────────────
  static const String editProfile = '$profile/edit';
  static const String changePassword = '$profile/change-password';
  static const String settings = '$profile/settings';

  // ────────────────────────────────────────────────────────────────────────────────────
  // -->  Standalone modules (outside shell — sccsessed from home)
  // ────────────────────────────────────────────────────────────────────────────────────


  static const String parkingHistoryNoBottomNav =
      '/my-hostel/parking-history-no-bottom-nav';
}

class RouteNames {
  // Onboarding / Auth
  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String login = 'login';
  static const String register = 'register';
  static const String forgotPassword = 'forgot-password';
  static const String verifyOtp = 'verify-otp';

  // Shell root (Stateful Shell Route)
  static const String home = 'home';
  static const String myHostel = 'my-hostel';
  static const String wallet = 'wallet';
  static const String profile = 'profile';
  static const String products = 'products';

  static const String parkingHistory = 'parking-history';
  static const String parkingHistoryNoBottomNav =
      'parking-history-no-bottom-nav';
}

// class RouteConstants {
//   RouteConstants._();

//   // Auth Routes
//   static const String splash = '/splash';
//   static const String onboarding = '/onboarding';
//   static const String login = '/auth/login';
//   static const String register = '/auth/register';
//   static const String forgotPassword = '/auth/forgot-password';
//   static const String verifyOtp = '/auth/verify-otp';

//   // Main Dashboard
//   static const String dashboard = '/dashboard';

//   // SH Member Routes
//   // Home
//   static const String memberHome = '/member';
//   // Activities
//   static const String activitiesQuickAccess = '/member/activities-quick-access';
//   // static const String activitiesQuickAccess = 'activities-quick-access';
//   static const String bookingHistory = '/member/booking-history';
//   static const String rentHistory = '/member/rent-history';
//   static const String packageHistory = '/member/package-history';
//   static const String bedHistory = '/member/bed-history';
//   static const String branchHistory = '/member/branch-history';
//   static const String amenityHistory = '/member/amenity-history';
//   static const String cancelHistory = '/member/cancel-history';
//   static const String checkoutHistory = '/member/checkout-history';
//   static const String mealHistory = '/member/meal-history';
//   static const String purchaseHistory = '/member/purchase-history';
//   static const String cardHistory = '/member/card-history';
//   static const String parkingHistory = '/member/parking-history';
//   static const String rechargeHistory = '/member/recharge-history';
//   static const String walletPayment = '/member/wallet-payment';
//   static const String numberHistory = '/member/number-history';
//   static const String complainHistory = '/member/complain-history';
//   static const String feedbackHistory = '/member/feedback-history';
//   // My Requests
//   static const String requestQuickAccess = '/member/request-quick-access';
//   static const String payDueRent = '/member/pay-due-rent';
//   static const String bedChange = '/member/bed-change';
//   static const String cardChange = '/member/card-change';
//   static const String branchChange = '/member/branch-change';
//   static const String upgradePackage = '/member/upgrade-package';
//   static const String parkingRequest = '/member/parking-request';
//   static const String foodToken = '/member/food-token';
//   static const String foodReview = '/member/food-review';
//   static const String cancelRequest = '/member/cancel-request';
//   static const String complainSubmit = '/member/complain-submit';
//   static const String feedbackSubmit = '/member/feedback-submit';

//   // Product Routes
//   static const String productList = '/member/products';
//   static const String productDetails = 'dashboard/products/:id';

//   // SH Cash Routes
//   static const String cashHome = '/cash';
//   static const String cashDashboard = '/cash/dashboard';
//   static const String cashBalance = '/cash/balance';
//   static const String earnPoints = '/cash/earn';
//   static const String redeemPoints = '/cash/redeem';
//   static const String cashTransactionHistory = '/cash/transactions';
//   static const String transactionDetails = '/cash/transaction/:id';
//   static const String rewardsCatalog = '/cash/rewards';
//   static const String rewardDetails = '/cash/reward/:id';
//   static const String myRewards = '/cash/my-rewards';
//   static const String pendingRewards = '/cash/rewards/pending';
//   static const String redeemedRewards = '/cash/rewards/redeemed';
//   static const String expiredPoints = '/cash/expired';
//   static const String pointTransfer = '/cash/transfer';
//   static const String transferHistory = '/cash/transfer/history';
//   static const String referralPoints = '/cash/referral';
//   static const String bookingPoints = '/cash/booking-points';
//   static const String bonusPoints = '/cash/bonus';
//   static const String cashStatements = '/cash/statements';
//   static const String tierBenefits = '/cash/tiers';
//   static const String loyaltyLevel = '/cash/loyalty';
//   static const String cashSettings = '/cash/settings';

//   // SH Sale Routes
//   static const String saleHome = '/sale';
//   static const String saleDashboard = '/sale/dashboard';
//   static const String wholesaleBooking = '/sale/wholesale/create';
//   static const String bulkBooking = '/sale/bulk/create';
//   static const String seatSelection = '/sale/seats';
//   static const String wholesaleOrders = '/sale/orders';
//   static const String activeOrders = '/sale/orders/active';
//   static const String pendingOrders = '/sale/orders/pending';
//   static const String completedOrders = '/sale/orders/completed';
//   static const String cancelledOrders = '/sale/orders/cancelled';
//   static const String orderDetails = '/sale/order/:id';
//   static const String pricingPlans = '/sale/pricing';
//   static const String discountManagement = '/sale/discounts';
//   static const String commission = '/sale/commission';
//   static const String saleReports = '/sale/reports';
//   static const String revenueReports = '/sale/revenue';
//   static const String bookingAnalytics = '/sale/analytics';
//   static const String customerManagement = '/sale/customers';
//   static const String inventory = '/sale/inventory';
//   static const String availabilityCalendar = '/sale/availability';
//   static const String quotation = '/sale/quotation';
//   static const String invoice = '/sale/invoice/:id';
//   static const String paymentTracking = '/sale/payments';
//   static const String saleSettings = '/sale/settings';

//   // SH Launcher Routes
//   static const String launcherHome = '/launcher';
//   static const String launcherDashboard = '/launcher/dashboard';
//   static const String contentCreation = '/launcher/content/create';
//   static const String videoUpload = '/launcher/video/upload';
//   static const String photoUpload = '/launcher/photo/upload';
//   static const String contentLibrary = '/launcher/content';
//   static const String myContent = '/launcher/content/my';
//   static const String publishedContent = '/launcher/content/published';
//   static const String draftContent = '/launcher/content/drafts';
//   static const String contentAnalytics = '/launcher/analytics';
//   static const String shareLinks = '/launcher/share';
//   static const String referralLinks = '/launcher/referral';
//   static const String campaignList = '/launcher/campaigns';
//   static const String activeCampaigns = '/launcher/campaigns/active';
//   static const String campaignDetails = '/launcher/campaign/:id';
//   static const String earnings = '/launcher/earnings';
//   static const String earningsDashboard = '/launcher/earnings/dashboard';
//   static const String earningHistory = '/launcher/earnings/history';
//   static const String commissionDetails = '/launcher/commission';
//   static const String withdrawal = '/launcher/withdrawal';
//   static const String withdrawalHistory = '/launcher/withdrawal/history';
//   static const String performanceMetrics = '/launcher/performance';
//   static const String leaderboard = '/launcher/leaderboard';
//   static const String launcherSettings = '/launcher/settings';

//   // SH Wallet Routes
//   static const String walletHome = '/wallet';
//   static const String quickAccess = '/member/quick-access';
//   static const String currentBalance = '/member/current-balance';
//   static const String deposit = '/member/deposit';
//   static const String withdraw = '/member/withdraw';
//   static const String transfer = '/member/transfer';
//   static const String received = '/member/received';
//   static const String walletHistory = '/member/wallet-history';

//   // Common Routes
//   static const String profile = '/profile';
//   static const String editProfile = '/profile/edit';
//   static const String changePassword = '/profile/change-password';
//   static const String settings = '/settings';
//   static const String notificationSettings = '/settings/notifications';
//   static const String privacySettings = '/settings/privacy';
//   static const String about = '/settings/about';
//   static const String notifications = '/notifications';
// }
