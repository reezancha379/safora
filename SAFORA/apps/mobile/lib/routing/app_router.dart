/// SAFORA Application Routing
///
/// Based on design.md bottom navigation:
/// 1. Home - current status, quick actions, active alerts
/// 2. Ask SAFORA - agent chat and quick prompts
/// 3. Guides - offline survival and first-aid library
/// 4. Map - current location, saved places, downloaded regions
/// 5. Profile - safety circle, language, privacy, downloads, settings
///
/// Plus persistent SOS entry point

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../config/app_config.dart';
import '../shared/theme/app_colors.dart';
import '../features/safora_screens.dart';
import '../shared/widgets/states/loading_state.dart';
import '../shared/widgets/states/error_state.dart';

/// GoRouter configuration for SAFORA
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: AppConfig.debugLogging,
  routes: [
    // Main shell with bottom navigation
    ShellRoute(
      builder: (context, state, child) {
        return _MainShell(child: child);
      },
      routes: [
        // Home tab
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        // Ask SAFORA tab
        GoRoute(
          path: '/ask',
          name: 'ask',
          builder: (context, state) => const AskScreen(),
        ),
        // Guides tab
        GoRoute(
          path: '/guides',
          name: 'guides',
          builder: (context, state) => const GuidesScreen(),
          routes: [
            // Guide detail
            GoRoute(
              path: ':guideId',
              name: 'guide-detail',
              builder: (context, state) {
                final guideId = state.pathParameters['guideId']!;
                return GuideDetailScreen(guideId: guideId);
              },
            ),
          ],
        ),
        // Map tab
        GoRoute(
          path: '/map',
          name: 'map',
          builder: (context, state) => const MapScreen(),
        ),
        // Profile tab
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
          routes: [
            // Settings
            GoRoute(
              path: 'settings',
              name: 'settings',
              builder: (context, state) => const SettingsScreen(),
            ),
            // Language
            GoRoute(
              path: 'language',
              name: 'language',
              builder: (context, state) => const LanguageScreen(),
            ),
            // Region
            GoRoute(
              path: 'region',
              name: 'region',
              builder: (context, state) => const RegionScreen(),
            ),
            // Downloads
            GoRoute(
              path: 'downloads',
              name: 'downloads',
              builder: (context, state) => const DownloadsScreen(),
            ),
            // Safety Circle
            GoRoute(
              path: 'safety-circle',
              name: 'safety-circle',
              builder: (context, state) => const SafetyCircleScreen(),
            ),
            // Privacy
            GoRoute(
              path: 'privacy',
              name: 'privacy',
              builder: (context, state) => const PrivacyScreen(),
            ),
            // About
            GoRoute(
              path: 'about',
              name: 'about',
              builder: (context, state) => const AboutScreen(),
            ),
          ],
        ),
      ],
    ),
    // SOS - Full screen modal (not in bottom nav)
    GoRoute(
      path: '/sos',
      name: 'sos',
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: const SosScreen(),
          transitionDuration: Duration(milliseconds: AppConfig.pageTransitionMs),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                ),
              ),
              child: child,
            );
          },
        );
      },
    ),
    // SOS Compose
    GoRoute(
      path: '/emergency-contacts',
      name: 'emergencyContacts',
      builder: (_, __) => const SaforaContactsScreen(),
    ),
    GoRoute(
      path: '/sos/compose',
      name: 'sos-compose',
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: const SosComposeScreen(),
          transitionDuration: Duration(milliseconds: AppConfig.pageTransitionMs),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                ),
              ),
              child: child,
            );
          },
        );
      },
    ),
    // Onboarding (for first launch)
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingScreen(),
          transitionDuration: Duration(milliseconds: AppConfig.pageTransitionMs),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
      },
    ),
    // Login/Register (if auth is added)
    GoRoute(
      path: '/auth/login',
      name: 'login',
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: const LoginScreen(),
          transitionDuration: Duration(milliseconds: AppConfig.pageTransitionMs),
          transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
        );
      },
    ),
    GoRoute(
      path: '/auth/register',
      name: 'register',
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: const RegisterScreen(),
          transitionDuration: Duration(milliseconds: AppConfig.pageTransitionMs),
          transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
        );
      },
    ),
  ],
  // Error handling
  errorBuilder: (context, state) => _ErrorScreen(error: state.error),
  // Redirect for first launch
  redirect: (context, state) {
    // TODO: Implement first launch redirect to onboarding
    return null;
  },
);

/// Main shell with bottom navigation
class _MainShell extends StatefulWidget {
  final Widget child;

  const _MainShell({required this.child});

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  int _currentIndex = 0;

  static const List<_NavItem> _navItems = [
    _NavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/',
    ),
    _NavItem(
      icon: Icons.chat_bubble_outline,
      activeIcon: Icons.chat_bubble,
      label: 'Ask SAFORA',
      route: '/ask',
    ),
    _NavItem(
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book,
      label: 'Guides',
      route: '/guides',
    ),
    _NavItem(
      icon: Icons.map_outlined,
      activeIcon: Icons.map,
      label: 'Map',
      route: '/map',
    ),
    _NavItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Profile',
      route: '/profile',
    ),
  ];

  bool _indexInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // GoRouterState.of(context) depends on an inherited widget, so it must
    // not be called from initState(). Guard against repeated invocations.
    if (!_indexInitialized) {
      _indexInitialized = true;
      _updateCurrentIndex();
    }
  }

  @override
  void didUpdateWidget(covariant _MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    _indexInitialized = true;
    _updateCurrentIndex();
  }

  void _updateCurrentIndex() {
    final location = GoRouterState.of(context).uri.toString();
    final index = _navItems.indexWhere((item) => location.startsWith(item.route));
    if (index != -1 && index != _currentIndex) {
      setState(() => _currentIndex = index);
    }
  }

  void _onItemTapped(int index) {
    final route = _navItems[index].route;
    // Always navigate: tapping Home while already home must still work.
    if (index != _currentIndex) setState(() => _currentIndex = index);
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: _buildBottomNav(context),
      // SOS is intentionally not a center-docked FAB: it overlapped content
      // and the navigation bar. It is reachable from Home and its own route.
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onItemTapped,
      type: BottomNavigationBarType.fixed,
      items: _navItems.map((item) {
        final isActive = _navItems.indexOf(item) == _currentIndex;
        return BottomNavigationBarItem(
          icon: Icon(item.icon),
          activeIcon: Icon(item.activeIcon),
          label: item.label,
        );
      }).toList(),
    );
  }

  Widget _buildSosFab(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => context.push('/sos/compose'),
      icon: const Icon(Icons.emergency_outlined, size: 24),
      label: const Text('SOS'),
      backgroundColor: SaforaColors.emergencyRed,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      extendedPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    );
  }
}

/// Navigation item configuration
class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
  });
}

/// Placeholder screens (to be implemented in later phases)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SAFORA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/profile/settings'),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: const SaforaHomeScreen(),
    );
  }
}

class AskScreen extends StatelessWidget {
  const AskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ask SAFORA')),
      body: const SaforaAskScreen(),
    );
  }
}

class GuidesScreen extends StatelessWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guides')),
      body: const SaforaGuidesScreen(),
    );
  }
}

class GuideDetailScreen extends StatelessWidget {
  final String guideId;

  const GuideDetailScreen({super.key, required this.guideId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Guide: $guideId')),
      body: SaforaInfoScreen(
        title: 'Guide detail',
        body: 'Guide: $guideId. Curated offline guidance is available in the Guides tab.',
      ),
    );
  }
}

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map')),
      body: const SaforaMapScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Settings'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/settings'),
          ),
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: const Text('Language'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/language'),
          ),
          ListTile(
            leading: const Icon(Icons.public_outlined),
            title: const Text('Region'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/region'),
          ),
          ListTile(
            leading: const Icon(Icons.download_outlined),
            title: const Text('Downloads'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/downloads'),
          ),
          ListTile(
            leading: const Icon(Icons.group_outlined),
            title: const Text('Safety Circle'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/safety-circle'),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/privacy'),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/about'),
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const SaforaSettingsScreen(),
    );
  }
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Language')),
      body: const SaforaInfoScreen(
        title: 'Language',
        body: 'English is fully curated. नेपाली content is limited to offline guides.',
      ),
    );
  }
}

class RegionScreen extends StatelessWidget {
  const RegionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Region')),
      body: const SaforaInfoScreen(
        title: 'Region',
        body: 'Emergency numbers: US 911, Nepal 112, India 112. Verify locally.',
      ),
    );
  }
}

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downloads')),
      body: const SaforaInfoScreen(
        title: 'Downloads',
        body: 'Offline guides are bundled with the app. Region downloads are not configured.',
      ),
    );
  }
}

class SafetyCircleScreen extends StatelessWidget {
  const SafetyCircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety Circle')),
      body: const SaforaSafetyCircleScreen(),
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy')),
      body: const SaforaInfoScreen(
        title: 'Privacy',
        body: 'Location is shared only with explicit consent. No background tracking is active.',
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const SaforaInfoScreen(
        title: 'About SAFORA',
        body: 'SAFORA 1.0.0 — offline-first disaster preparedness and emergency response companion.',
      ),
    );
  }
}

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SOS'),
        backgroundColor: SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
      ),
      body: const SaforaSosScreen(),
    );
  }
}

class SosComposeScreen extends StatelessWidget {
  const SosComposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compose SOS'),
        backgroundColor: SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
      ),
      body: const SaforaSosComposeScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SaforaInfoScreen(
        title: 'Welcome to SAFORA',
        body: 'Prepare before disaster strikes. Use guides offline, keep emergency contacts ready, and send an SOS when needed.',
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: const SaforaInfoScreen(
        title: 'Login',
        body: 'Accounts are not configured in this prototype. The app works offline without sign-in.',
      ),
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: const SaforaInfoScreen(
        title: 'Register',
        body: 'Accounts are not configured in this prototype. The app works offline without sign-in.',
      ),
    );
  }
}

/// Error screen for routing errors
class _ErrorScreen extends StatelessWidget {
  final Exception? error;

  const _ErrorScreen({this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ErrorState.generic(
        title: 'Navigation Error',
        message: 'The requested screen could not be found.',
        details: error?.toString(),
        onRetry: () => context.go('/'),
        retryLabel: 'Go Home',
      ),
    );
  }
}