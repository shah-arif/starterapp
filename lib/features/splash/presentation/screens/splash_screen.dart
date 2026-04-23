import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:starterapp/core/config/env_config.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/constants/route_constants.dart';
import 'package:starterapp/core/update/domain/entities/app_version_entity.dart';
import 'package:starterapp/core/utils/app_launch_url.dart';
import 'package:starterapp/core/utils/extensions.dart';
import 'package:starterapp/features/splash/presentation/provider/splash_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _textController;
  late final AnimationController _loaderController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _loaderOpacity;

  /// Prevents the listener from firing multiple times for the same state.
  bool _overlayShown = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initialize();
  }

  void _setupAnimations() {
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeIn));
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
        );
    _loaderOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _loaderController, curve: Curves.easeIn));

    _logoController.forward().then((_) {
      _textController.forward().then((_) {
        _loaderController.forward();
      });
    });
  }

  Future<void> _initialize() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (!mounted) return;
    ref
        .read(splashProvider.notifier)
        .initialize(
          currentInstalledVersion: packageInfo.version,
          isIos: Platform.isIOS,
        );
  }

  void _navigateToHome() {
    if (!mounted) return;
    context.goNamed(RouteNames.home);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _loaderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    ref.listen<SplashState>(splashProvider, (_, state) {
      if (_overlayShown) return;

      switch (state) {
        case SplashStateReady():
          _navigateToHome();

        case SplashStateError():
          _overlayShown = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showBlockingDialog(
              context,
              icon: Icons.error_rounded,
              iconColor: colorScheme.error,
              title: 'Error',
              body: 'Something went wrong.\nPlease try again later.',
            );
          });

        case SplashStateUpdateAvailable(:final version, :final forceUpdate):
          _overlayShown = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showUpdateSheet(context, version, forceUpdate: forceUpdate);
          });

        case SplashStateMaintenance(:final notice):
          _overlayShown = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showBlockingDialog(
              context,
              icon: Icons.build_rounded,
              iconColor: Colors.orange,
              title: 'Under Maintenance',
              body: notice.isNotEmpty
                  ? notice
                  : 'We\'re making things better for you.\nPlease check back soon.',
            );
          });

        case SplashStateTerminated(:final notice):
          _overlayShown = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showBlockingDialog(
              context,
              icon: Icons.do_not_disturb_on_rounded,
              iconColor: colorScheme.error,
              title: 'App Discontinued',
              body: notice.isNotEmpty
                  ? notice
                  : 'This version of the app is no longer supported.\nThank you for using our service.',
            );
          });

        case SplashStateLoading():
          break;
      }
    });

    // PopScope on the scaffold itself: the splash screen has nothing to pop
    // back to, so we always block the system back button here.
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── Logo ───────────────────────────────────────────────
                      AnimatedBuilder(
                        animation: _logoController,
                        builder: (_, _) => Opacity(
                          opacity: _logoOpacity.value,
                          child: Transform.scale(
                            scale: _logoScale.value,
                            child: Container(
                              width: 110,
                              height: 110,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary.withOpacity(
                                      0.25,
                                    ),
                                    blurRadius: 32,
                                    spreadRadius: 4,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.flutter_dash,
                                size: 60,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: AppConstants.paddingLarge),

                      // ── App name + tagline ─────────────────────────────────
                      AnimatedBuilder(
                        animation: _textController,
                        builder: (_, _) => SlideTransition(
                          position: _textSlide,
                          child: Opacity(
                            opacity: _textOpacity.value,
                            child: Column(
                              children: [
                                Text(
                                  EnvConfig.appName,
                                  style: context.textTheme.headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: -0.5,
                                        color: colorScheme.onSurface,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Your home away from home',
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Bottom loader ──────────────────────────────────────────────
              AnimatedBuilder(
                animation: _loaderController,
                builder: (_, _) => Opacity(
                  opacity: _loaderOpacity.value,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppConstants.paddingLarge * 2,
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 32,
                          height: 32,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Getting things ready…',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Update Bottom Sheet ──────────────────────────────────────────────────

  void _showUpdateSheet(
    BuildContext context,
    PlatformVersionEntity version, {
    required bool forceUpdate,
  }) {
    showModalBottomSheet<void>(
      context: context,
      // Barrier + drag disabled for force; allowed for optional.
      isDismissible: !forceUpdate,
      enableDrag: !forceUpdate,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _UpdateSheet(
        version: version,
        forceUpdate: forceUpdate,
        onUpdate: () => appLaunchUrl(version.platformUrl),
        onSkip: () {
          Navigator.of(context).pop();
          _navigateToHome();
        },
      ),
    ).then((_) {
      // Safety net: fires whenever the sheet closes for ANY reason.
      // Covers swipe-to-dismiss and barrier tap on optional updates.
      // For force update the sheet cannot close so this never fires early.
      if (!forceUpdate && mounted) {
        _navigateToHome();
      }
    });
  }

  // ── Blocking Dialog (Maintenance / Terminated) ───────────────────────────

  void _showBlockingDialog(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String body,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _BlockingDialog(
        icon: icon,
        iconColor: iconColor,
        title: title,
        body: body,
      ),
    );
    // Terminal state — no .then() needed; the user must stay on this screen.
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Update Bottom Sheet Widget
// ─────────────────────────────────────────────────────────────────────────────

class _UpdateSheet extends StatelessWidget {
  const _UpdateSheet({
    required this.version,
    required this.forceUpdate,
    required this.onUpdate,
    required this.onSkip,
  });

  final PlatformVersionEntity version;
  final bool forceUpdate;
  final VoidCallback onUpdate;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    // PopScope inside the sheet is the KEY fix:
    // • Force update  → canPop: false  — Android back button does nothing.
    // • Optional update → canPop: true — back button closes sheet; the
    //   .then() callback in _showUpdateSheet navigates to home safely.
    return PopScope(
      canPop: !forceUpdate,
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Icon + badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.system_update_rounded,
                      size: 36,
                      color: colorScheme.primary,
                    ),
                  ),
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: forceUpdate
                            ? colorScheme.error
                            : colorScheme.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        forceUpdate ? 'Required' : 'Optional',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: forceUpdate
                              ? colorScheme.onError
                              : colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                'Update Available',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                forceUpdate
                    ? 'This update is required to continue using the app.'
                    : 'A new version is ready. Update for the best experience.',
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),

              // Release notes
              if (version.releaseNote.isNotEmpty) ...[
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "What's new",
                        style: context.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        version.releaseNote,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 28),

              // Update button
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onUpdate,
                  icon: const Icon(Icons.download_rounded),
                  label: const Text('Update Now'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              // "Maybe Later" — optional updates only
              if (!forceUpdate) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Maybe Later',
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Blocking Dialog Widget  (Maintenance / Terminated)
// ─────────────────────────────────────────────────────────────────────────────

class _BlockingDialog extends StatelessWidget {
  const _BlockingDialog({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    // PopScope with canPop: false ensures that neither the Android back button
    // nor the predictive-back gesture can close this dialog.
    return PopScope(
      canPop: false,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: iconColor),
              ),

              const SizedBox(height: 20),

              Text(
                title,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              Text(
                body,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 28),

              Divider(color: colorScheme.outlineVariant, height: 1),

              const SizedBox(height: 16),

              Text(
                'Please try again later or contact support.',
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
