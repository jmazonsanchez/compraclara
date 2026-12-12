import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'data/providers/app_providers.dart';
import 'presentation/security/lock_screen.dart';
import 'presentation/splash/splash_screen.dart';
import 'presentation/theme/app_theme.dart';

class CompraClaraApp extends ConsumerStatefulWidget {
  const CompraClaraApp({super.key});

  @override
  ConsumerState<CompraClaraApp> createState() => _CompraClaraAppState();
}

class _CompraClaraAppState extends ConsumerState<CompraClaraApp>
    with WidgetsBindingObserver {
  DateTime? _pausedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final config = ref.read(businessConfigStreamProvider).asData?.value;
    if (config == null || !config.securityEnabled) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _pausedAt = DateTime.now();
    } else if (state == AppLifecycleState.resumed && _pausedAt != null) {
      final elapsed = DateTime.now().difference(_pausedAt!).inSeconds;
      _pausedAt = null;
      if (elapsed >= config.autoLockSeconds) {
        ref.read(appLockProvider.notifier).lock();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(activeThemeStateProvider);
    final config = ref.watch(businessConfigStreamProvider).asData?.value;
    final isLocked = ref.watch(appLockProvider);
    final showGlobalLock = isLocked &&
        (config?.onboardingCompleted ?? false) &&
        (config?.securityEnabled ?? false);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(
        themeState.palette,
        brightness: Brightness.light,
      ),
      darkTheme: AppTheme.buildTheme(
        themeState.palette,
        brightness: Brightness.dark,
      ),
      themeMode: themeState.mode,
      home: const SplashScreen(),
      builder: (context, child) {
        if (!showGlobalLock) return child ?? const SizedBox.shrink();
        return Stack(
          children: [
            child ?? const SizedBox.shrink(),
            Positioned.fill(
              child: HeroControllerScope.none(
                child: Navigator(
                  onGenerateRoute: (_) => MaterialPageRoute<void>(
                    builder: (_) => const LockScreen(),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
