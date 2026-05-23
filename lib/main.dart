import 'package:canon_track/services/local_inventory_storage.dart';
import 'package:canon_track/screens/inventory_home_page.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalInventoryStorage.init();
  runApp(const CanonTrackApp());
}

class CanonTrackApp extends StatelessWidget {
  const CanonTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    const canonRed = Color(0xFFC8102E);
    const ink = Color(0xFF1F2933);

    return MaterialApp(
      title: 'CanonTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: canonRed,
          primary: canonRed,
          secondary: ink,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F6F8),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: Colors.white,
          foregroundColor: ink,
          elevation: 0,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: canonRed,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFFE4E7EC)),
          ),
        ),
      ),
      home: const InventoryHomePage(),
    );
  }
}
