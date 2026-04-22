import 'package:flutter/material.dart';
import 'package:task/screen/gallery.dart';
import 'package:task/screen/settings.dart';

class MainShell extends StatefulWidget {
  final String name;
  final String email;

  const MainShell({super.key, required this.name, required this.email});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  late List<Widget> screens;

  @override
  void initState() {
    super.initState();

    screens = [
      GalleryScreen(),
      SettingsScreen(name: widget.name, email: widget.email),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.color_lens),
            label: "Gallery",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
