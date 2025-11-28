import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_reminder/screens/add_med.dart';
import 'package:med_reminder/screens/dashboard_page.dart';
import 'package:med_reminder/screens/home_page.dart';
import 'package:med_reminder/screens/settings_page.dart';
import 'package:med_reminder/utils/enum_extensions.dart';
import 'package:med_reminder/utils/time_of_day.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  late Box<List<String>> _usernamesBox;
  List<String> _usernames = [];
  String? _selectedUsername;

  @override
  void initState() {
    super.initState();
    _usernamesBox = Hive.box<List<String>>('usernames');
    _loadUsernames();
    // Listen for changes in the usernames box and update the UI accordingly
    _usernamesBox.listenable().addListener(_onUsernamesChanged);

    Future.delayed(const Duration(seconds: 1), () {
      FlutterNativeSplash.remove();
    });
  }

  @override
  void dispose() {
    // Clean up the listener when the widget is disposed
    _usernamesBox.listenable().removeListener(_onUsernamesChanged);
    super.dispose();
  }

  void _onUsernamesChanged() {
    // This is called when the usernames box notifies its listeners of a change
    _loadUsernames();
  }

  void _loadUsernames() {
    final storedUsernames =
        _usernamesBox.get('user_list', defaultValue: <String>[]);
    final newUsernameList = List<String>.from(storedUsernames!);

    setState(() {
      _usernames = newUsernameList;
      // If the currently selected user is no longer in the list (e.g., deleted),
      // or if no user was selected, update the selection.
      if (!_usernames.contains(_selectedUsername)) {
        _selectedUsername = _usernames.isNotEmpty ? _usernames.first : null;
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Pages list is now built here to pass the selected username
    final List<Widget> pages = <Widget>[
      HomePage(selectedUsername: _selectedUsername),
      const DashboardPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Good ${getCurrentTime().toShortString()}!"),
        actions: [
          if (_usernames.isNotEmpty && _selectedUsername != null)
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: DropdownButton<String>(
                value: _selectedUsername,
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedUsername = newValue;
                  });
                },
                items: _usernames.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                underline: Container(),
                icon: const Icon(Icons.person_outline),
              ),
            ),
        ],
      ),
      body: pages.elementAt(_selectedIndex),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Scaffold(
                resizeToAvoidBottomInset: false,
                appBar: AppBar(title: const Text('Add New Medicine')),
                body: const SafeArea(
                  child: AddMed(),
                ),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
