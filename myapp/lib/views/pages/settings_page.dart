import 'package:flutter/material.dart';
import '../../data/constants.dart';
import '../widgets/profile_avatar.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;

  final Map<String, bool> _toggles = {
    'Dark Mode': true,
    'Push Notifications': true,
    'Location Services': true,
   
  };

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..forward();
    _fadeAnim = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          
          Container(
            color: const Color(0xFF242526),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ProfileAvatar(
                  radius: 32,
                  showEditBadge: true,
              
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(kUserName,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 17)),
                      Text(kUserHandle,
                          style: TextStyle(
                              color: Colors.white54, fontSize: 13)),
                      SizedBox(height: 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Account section 
          _settingsSection('Account', [
            _settingsTile(Icons.lock_rounded, 'Password & Security',
                const Color(0xFF1877F2)),
            _settingsTile(Icons.privacy_tip_rounded, 'Privacy',
                const Color(0xFF4CAF50)),
            _settingsTile(Icons.face_rounded, 'Personal Information',
                const Color(0xFFFF9800)),
          ]),
          const SizedBox(height: 8),

          // Log out 
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 4),
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout_rounded,
                  color: Colors.redAccent),
              label: const Text('Log Out',
                  style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.redAccent),
                padding:
                    const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _settingsSection(String title, List<Widget> tiles) {
    return Container(
      color: const Color(0xFF242526),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(title,
                style: TextStyle(
                    color: Colors.teal.shade300,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1)),
          ),
          ...tiles,
        ],
      ),
    );
  }

  Widget _settingsTile(IconData icon, String label, Color color) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(label,
          style:
              const TextStyle(color: Colors.white, fontSize: 15)),
      trailing: const Icon(Icons.chevron_right,
          color: Colors.white38),
      onTap: () {},
    );
  }

  Widget _toggleTile(String label, bool value) {
    return SwitchListTile(
      value: value,
      onChanged: (v) => setState(() => _toggles[label] = v),
      activeColor: const Color(0xFF1877F2),
      title: Text(label,
          style:
              const TextStyle(color: Colors.white, fontSize: 15)),
    );
  }
}
