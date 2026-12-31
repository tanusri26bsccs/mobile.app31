import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/pets_screen.dart';
import 'screens/records_screen.dart';
import 'screens/vets_screen.dart';
import 'theme/app_theme.dart';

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
      HomeScreen(onFindVet: () => setState(() => _selectedIndex = 1)),
      const VetsScreen(),
      const PetsScreen(),
      const RecordsScreen(),
    ];

    return MaterialApp(
      title: 'PawCare Pet Telehealth',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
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
              icon: Icon(Icons.video_call_outlined),
              selectedIcon: Icon(Icons.video_call),
              label: 'Vets',
            ),
            NavigationDestination(
              icon: Icon(Icons.pets_outlined),
              selectedIcon: Icon(Icons.pets),
              label: 'Pets',
            ),
            NavigationDestination(
              icon: Icon(Icons.folder_shared_outlined),
              selectedIcon: Icon(Icons.folder_shared),
              label: 'Records',
            ),
          ],
        ),
      ),
    );
  }
}
