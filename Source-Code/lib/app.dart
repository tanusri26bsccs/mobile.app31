import 'package:material_ui/material_ui.dart';

import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/services_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_container.dart';

class PetTelehealthApp extends StatefulWidget {
  const PetTelehealthApp({super.key});

  @override
  State<PetTelehealthApp> createState() => _PetTelehealthAppState();
}

class _PetTelehealthAppState extends State<PetTelehealthApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onFindVet: () => setState(() => _selectedIndex = 2)),
      const AboutScreen(),
      const ServicesScreen(),
      const LoginScreen(),
    ];

    return MaterialApp(
      title: 'PawCare Pet Telehealth',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: ResponsiveContainer(
          child: IndexedStack(index: _selectedIndex, children: destinations),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info),
              label: 'About',
            ),
            NavigationDestination(
              icon: Icon(Icons.medical_services_outlined),
              selectedIcon: Icon(Icons.medical_services),
              label: 'Services',
            ),
            NavigationDestination(
              icon: Icon(Icons.login_outlined),
              selectedIcon: Icon(Icons.login),
              label: 'Login',
            ),
          ],
        ),
      ),
    );
  }
}
