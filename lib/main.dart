import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Theme & Services
import 'theme/app_theme.dart';
import 'services/mock_api_service.dart';
import 'services/preferences_service.dart';

// Providers
import 'providers/theme_provider.dart';
import 'providers/locale_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/booking_provider.dart';

// Localization
import 'l10n/app_localizations.dart';

// Screens
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/favorite_screen.dart';
import 'screens/scan_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/booking_summary_screen.dart';
import 'screens/booking_activity_screen.dart';
import 'screens/language_screen.dart';
import 'screens/help_screen.dart';
import 'screens/about_screen.dart';
import 'screens/version_screen.dart';

// Tambahan
import 'screens/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final preferencesService = PreferencesService(prefs);

  // Theme awal
  final initialTheme =
      (preferencesService.getThemeMode() ?? 'light') == 'dark'
          ? ThemeMode.dark
          : ThemeMode.light;

  // Locale awal
  final initialLocaleCode = preferencesService.getLocaleCode() ?? 'id';

  // Cek onboarding
  final isOnboardingDone = prefs.getBool("onboarding_done") ?? false;

  final mockApi = MockApiService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(preferencesService, initialTheme),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              LocaleProvider(preferencesService, Locale(initialLocaleCode)),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(mockApi, preferencesService),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => BookingProvider(),
        ),
      ],
      child: CafeApp(showOnboarding: !isOnboardingDone),
    ),
  );
}

class CafeApp extends StatelessWidget {
  final bool showOnboarding;

  const CafeApp({super.key, required this.showOnboarding});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cafe Cintanya Disini',

      // THEME
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      // LOCALIZATION
      locale: localeProvider.locale,
      supportedLocales: const [
        Locale('id'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],

      // INITIAL ROUTE
      initialRoute:
          showOnboarding ? OnboardingScreen.routeName : SplashScreen.routeName,

      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case OnboardingScreen.routeName:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case SplashScreen.routeName:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case LoginScreen.routeName:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RegisterScreen.routeName:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case HomeScreen.routeName:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case BookingScreen.routeName:
        return MaterialPageRoute(builder: (_) => const BookingScreen());
      case SettingsScreen.routeName:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case CartScreen.routeName:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case FavoriteScreen.routeName:
        return MaterialPageRoute(builder: (_) => const FavoriteScreen());
      case ScanScreen.routeName:
        return MaterialPageRoute(builder: (_) => const ScanScreen());
      case ProfileScreen.routeName:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case EditProfileScreen.routeName:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case BookingSummaryScreen.routeName:
        return MaterialPageRoute(
            builder: (_) => const BookingSummaryScreen());
      case BookingActivityScreen.routeName:
        return MaterialPageRoute(
            builder: (_) => const BookingActivityScreen());
      case LanguageScreen.routeName:
        return MaterialPageRoute(builder: (_) => const LanguageScreen());
      case HelpScreen.routeName:
        return MaterialPageRoute(builder: (_) => const HelpScreen());
      case AboutScreen.routeName:
        return MaterialPageRoute(builder: (_) => const AboutScreen());
      case VersionScreen.routeName:
        return MaterialPageRoute(builder: (_) => const VersionScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route tidak ditemukan')),
          ),
        );
    }
  }
}
