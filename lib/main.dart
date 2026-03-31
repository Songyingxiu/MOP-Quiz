import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/todo_screen.dart';
import 'screens/bmi_screen.dart';
import 'screens/portfolio_screen.dart';
import 'screens/prayer_screen.dart';

void main() {
  runApp(const SelfReminderApp());
}

class SelfReminderApp extends StatelessWidget {
  const SelfReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Self Reminder',
      debugShowCheckedModeBanner: false,
      // Global Nana Theme setup
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(
          0xFF121212,
        ), // Deep, moody background
        primaryColor: const Color(0xFF8B0000), // Blood red primary
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 2.0,
          ),
        ),
        fontFamily:
            'Roboto', // Change to 'Cinzel' or 'Playfair Display' later if you add custom fonts!
      ),
      home: const SplashScreen(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // List of our 4 screens
  final List<Widget> _pages = [
    const HomeScreen(),
    const BmiScreen(),
    const PortfolioScreen(),
    const PrayerScreen(),
    const TodoScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          // A sharp, subtle border separating the dark body from the black navbar
          border: Border(top: BorderSide(color: Color(0xFF2C2C2C), width: 1.5)),
          boxShadow: [
            BoxShadow(
              color: Colors
                  .black, // Dark harsh shadow instead of a soft drop shadow
              blurRadius: 15,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF0A0A0A), // Pitch black background
          selectedItemColor: const Color(0xFF8B0000), // Blood red active tab
          unselectedItemColor:
              Colors.grey.shade700, // Dim, distressed grey inactive tab
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 1.0,
          ),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home), // Sharper standard icon
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.monitor_weight),
              label: "BMI",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.style), // Edgy icon replacement for portfolio
              label: "Portfolio",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.mosque), // Melancholic time icon
              label: "Prayer Schedule",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fact_check), // A cool checklist icon
              label: "Tasks",
            ),
          ],
        ),
      ),
    );
  }
}
