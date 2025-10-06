import 'package:eight_app/home_page.dart';
import 'package:eight_app/profile_page.dart';
import 'package:eight_app/void_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  void navigation(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _indexPages = <Widget>[
    HomePage(),
    ProfilePage(),
    VoidPage(),
    VoidPage(),
    VoidPage(),
  ];

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Image.asset('assets/menu.icon.png'),
          ),
          centerTitle: true,
          title: Text(
            _selectedIndex == 1 ? 'Profile' : 'Home',
            style: TextStyle(color: Color.fromARGB(255, 89, 80, 133)),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: Image.asset('assets/settings_icon.png', height: 24),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: navigation,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/home_icon.png',
                height: 24,
                color: _selectedIndex == 0 ? Colors.black : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/uset_Icon.png',
                height: 24,
                color: _selectedIndex == 1 ? Colors.black : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/message_icon.png',
                height: 24,
                color: _selectedIndex == 2 ? Colors.black : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/book_icon.png',
                height: 24,
                color: _selectedIndex == 3 ? Colors.black : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/moon_icon.png',
                height: 24,
                color: _selectedIndex == 4 ? Colors.black : Colors.grey,
              ),
              label: '',
            ),
          ],
          selectedItemColor: Colors.black,
        ),
        body: _indexPages.elementAt(_selectedIndex),
      ),
    );
  }
}
