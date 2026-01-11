import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

// Pages
import 'pages/guest_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/admin_home_page.dart';
import 'pages/manage_packages_page.dart';
import 'pages/add_package_page.dart';
import 'pages/edit_package_page.dart';
import 'pages/manage_users_page.dart';
import 'pages/manage_reservations_page.dart';
import 'pages/booking_form_page.dart';
import 'pages/booking_summary_page.dart';
import 'pages/booking_success_page.dart';
import 'pages/my_reservations_page.dart';
import 'pages/edit_reservation_page.dart';
import 'pages/available_packages_page.dart';
import 'pages/package_details_page.dart';
import 'pages/admin_edit_reservation.dart';
import 'pages/admin_edit_user.dart';
import 'pages/debug_page.dart';
import 'pages/package_details_guest_page.dart';

// Providers
import 'providers/auth_provider.dart';

/// Needed to access Provider inside onGenerateRoute
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Restaurant Booking',
      debugShowCheckedModeBanner: false,

      // 🌸 PINK
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF1D1DC),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF1D1DC),
        appBarTheme: AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: const Color(0xFFF1D1DC),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            padding: MaterialStateProperty.all(
                const EdgeInsets.symmetric(vertical: 14)),
            shape: MaterialStateProperty.all(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            )),
            elevation: MaterialStateProperty.resolveWith<double?>(
              (states) => states.contains(MaterialState.pressed) ? 6.0 : 2.0,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.fuchsia: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      initialRoute: '/',
      onGenerateRoute: _generateRoute,
      onUnknownRoute: (_) => _errorRoute(),
    );
  }

  Route<dynamic> _generateRoute(RouteSettings settings) {
    final auth = Provider.of<AuthProvider>(
      navigatorKey.currentContext!,
      listen: false,
    );

    switch (settings.name) {
      // ---------- PUBLIC ----------
      case '/':
        return MaterialPageRoute(builder: (_) => GuestPage());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case '/register':
        return MaterialPageRoute(builder: (_) => RegisterPage());

      case '/debug':
        return MaterialPageRoute(builder: (_) => DebugPage());

      case '/available-packages':
        return MaterialPageRoute(builder: (_) => AvailablePackagesPage());

      case '/package-details':
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => PackageDetailsPage(data: args),
        );

      case '/package-details-guest':
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => PackageDetailsGuestPage(data: args),
        );


    // ---------- BOOKING ----------
      case '/booking-form':
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => BookingFormPage(
            packageName: args['name'],
            pricePerGuest: args['price'],
          ),
        );

      case '/booking-summary':
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => BookingSummaryPage(
            package: args['package'],
            price: args['price'],
            date: args['date'],
            time: args['time'],
            guests: args['guests'],
            total: args['total'],
          ),
        );

      case '/booking-success':
        return MaterialPageRoute(builder: (_) => BookingSuccessPage());

      case '/my-reservations':
        if (!auth.isLoggedIn) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => MyReservationsPage());

      case '/edit-reservation':
        if (!auth.isLoggedIn) return _unauthorizedRoute();
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => EditReservationPage(reservation: args),
        );

      // ---------- ADMIN ----------
      case '/admin-home':
        if (!auth.isAdmin) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => AdminHomePage());

      case '/manage-packages':
        if (!auth.isAdmin) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => ManagePackagesPage());

      case '/add-package':
        if (!auth.isAdmin) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => AddPackagePage());

      case '/edit-package':
        if (!auth.isAdmin) return _unauthorizedRoute();
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => EditPackagePage(package: args),
        );

      case '/manage-users':
        if (!auth.isAdmin) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => ManageUsersPage());

      case '/manage-reservations':
        if (!auth.isAdmin) return _unauthorizedRoute();
        return MaterialPageRoute(builder: (_) => ManageReservationsPage());

      case '/admin-edit-reservation':
        if (!auth.isAdmin) return _unauthorizedRoute();
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => AdminEditReservationPage(reservation: args),
        );

      case '/admin-edit-user':
        if (!auth.isAdmin) return _unauthorizedRoute();
        final args = settings.arguments;
        if (args is! Map<String, dynamic>) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => AdminEditUserPage(user: args),
        );

      default:
        return _errorRoute();
    }
  }
}

/// ---------- FALLBACK ROUTES ----------

Route _errorRoute() {
  return MaterialPageRoute(
    builder: (_) => const Scaffold(
      body: Center(child: Text('Invalid navigation data')),
    ),
  );
}

Route _unauthorizedRoute() {
  return MaterialPageRoute(
    builder: (_) => const Scaffold(
      body: Center(child: Text('Unauthorized access')),
    ),
  );
}
