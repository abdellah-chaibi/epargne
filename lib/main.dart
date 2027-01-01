import 'package:flutter/material.dart';
import 'screens/calcul_screen.dart';
import 'screens/liste_screen.dart';
import 'screens/profil_screen.dart';

void main() => runApp(const EpargneApp());

class EpargneApp extends StatelessWidget {
  const EpargneApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mon Épargne',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff176b5d)),
          scaffoldBackgroundColor: const Color(0xfff5f8f7),
          appBarTheme: const AppBarTheme(elevation: 0, scrolledUnderElevation: 0, backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent, centerTitle: false, titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xff14201d))),
          cardTheme: CardThemeData(elevation: 0, margin: EdgeInsets.zero, color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(elevation: 3, backgroundColor: Colors.white, selectedItemColor: Color(0xff176b5d), unselectedItemColor: Color(0xff60736e), selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600), unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w600)),
          filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: const Size(0, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), textStyle: const TextStyle(fontWeight: FontWeight.w700))),
          outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52), side: const BorderSide(color: Color(0xffc8d8d3)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), textStyle: const TextStyle(fontWeight: FontWeight.w700))),
          inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xffdce8e4))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xff176b5d), width: 2))),
        ),
        home: const MainNavigation(),
      );
}

class MainNavigation extends StatefulWidget { const MainNavigation({super.key}); @override State<MainNavigation> createState() => _MainNavigationState(); }
class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = const [ProfilScreen(), CalculScreen(), ListeScreen()];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: BottomNavigationBar(currentIndex: _currentIndex, onTap: (index) => setState(() => _currentIndex = index), items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), activeIcon: Icon(Icons.calculate), label: 'Calcul'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Opérations'),
        ]),
      );
}
