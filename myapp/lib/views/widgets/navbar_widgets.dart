import 'package:flutter/material.dart';
import '../../data/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, _) {
        return NavigationBar(
          backgroundColor: const Color(0xFF242526),
          indicatorColor: const Color(0xFF1877F2).withOpacity(0.2),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_rounded), label: 'Home'),
            NavigationDestination(
                icon: Icon(Icons.person_rounded), label: 'Profile'),
            NavigationDestination(
                icon: Icon(Icons.messenger_rounded), label: 'Messages'),
            NavigationDestination(
                icon: Icon(Icons.settings_rounded), label: 'Settings'),
          ],
          onDestinationSelected: (v) => selectedPageNotifier.value = v,
          selectedIndex: selectedPage,
        );
      },
    );
  }
}
