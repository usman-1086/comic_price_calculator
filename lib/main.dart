import 'package:comic_price/bloc/paywall/paywall_bloc.dart';
import 'package:comic_price/bloc/scan/scan_bloc.dart';
import 'package:comic_price/repository/in_app_purchase_repository.dart';
import 'package:comic_price/screens/first_screen.dart';
import 'package:comic_price/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'database/app_database.dart';

late AppDatabase database;

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  database = AppDatabase();

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('is_first_time') ?? true;
  final Widget initialScreen = isFirstTime ? const FirstScreen() : const HomeScreen();

  runApp(MyApp(initialScreen: initialScreen));
}

class MyApp extends StatelessWidget {
  final Widget initialScreen;

  const MyApp({super.key, required this.initialScreen});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PaywallBloc(InAppPurchaseRepository())),
        BlocProvider(create: (_) => ScanBloc())
      ],

      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeNotifier,
        builder: (context, currentMode, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: const Color(0xFFF8F9FA),
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF2F80ED),
                surface: Colors.white,
                onSurface: Color(0xFF1A1A1A),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFF8F9FA),
                elevation: 0,
                iconTheme: IconThemeData(color: Color(0xFF1A1A1A)),
                titleTextStyle: TextStyle(color: Color(0xFF1A1A1A), fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF0D0D1A),
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF2F80ED),
                surface: Color(0xFF1A1A1A),
                onSurface: Colors.white,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF0D0D1A),
                elevation: 0,
                iconTheme: IconThemeData(color: Colors.white),
                titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            themeMode: currentMode,

            home: initialScreen,
          );
        },
      ),
    );
  }
}