import 'package:flutter/material.dart';
import 'package:myapp/views/pages/home_page.dart';
import 'package:myapp/views/pages/message_page.dart';
import 'package:myapp/views/pages/profile_page.dart';
import 'package:myapp/views/pages/settings_page.dart';
import '../../data/notifiers.dart';
import '../../data/constants.dart';
import '../widgets/navbar_widgets.dart';
import '../widgets/profile_avatar.dart';

final List<Widget> _pages = [
  const HomePage(),
  const ProfilePage(),
  const MessagePage(),
  const SettingsPage(),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  void _selectPage(BuildContext context, int index) {
    selectedPageNotifier.value = index;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF18191A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF242526),
        elevation: 1,
        title: const Text(
          'CUARES',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        
      ),
      drawer: _buildDrawer(context),
      body: ValueListenableBuilder<int>(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              final offset = Tween<Offset>(
                begin: const Offset(0.04, 0),
                end: Offset.zero,
              ).animate(animation);
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(position: offset, child: child),
              );
            },
            child: KeyedSubtree(
              key: ValueKey<int>(selectedPage),
              child: _pages.elementAt(selectedPage),
            ),
          );
        },
      ),
      bottomNavigationBar: const NavbarWidget(),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF242526),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Profile header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ProfileAvatar(
                    radius: 30,
                    showEditBadge: true,
                    onTap: () {
                      Navigator.pop(context);
              
                    },
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kUserName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                     
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white12),
            // Navigation items 
            _drawerItem(context, Icons.home_rounded, 'Home', 0),
            _drawerItem(context, Icons.person_rounded, 'Profile', 1),
            _drawerItem(context, Icons.messenger_rounded, 'Messages', 2),
            _drawerItem(context, Icons.settings_rounded, 'Settings', 3),
            const Divider(color: Colors.white12),
            
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String label,
    int pageIndex, {
    Color color = const Color(0xFF1877F2),
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title:
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 15)),
      onTap: () {
        if (pageIndex >= 0) {
          _selectPage(context, pageIndex);
        } else {
          Navigator.pop(context);
        }
      },
    );
  }
}
