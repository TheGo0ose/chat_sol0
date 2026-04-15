import 'package:flutter/material.dart';
import '../pages/all_members_chat.dart';
import '../services/auth/auth_service.dart';
import '../pages/settings_page.dart';
import '../utils/solo_colors.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void logout() {
    final auth = AuthService();
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: SoloColors.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                    color: SoloColors.accent,
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.forum_rounded, color: Colors.white, size: 50),
                      const SizedBox(height: 10),
                      const Text(
                          "SOLO CHAT", // Новое название
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2
                          )
                      ),
                    ],
                  ),
                ),
              ),
              _buildDrawerItem(Icons.person_rounded, "IND CHATS", () => Navigator.pop(context)),
              _buildDrawerItem(Icons.groups_rounded, "COM CHAT", () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AllMembersChat()));
              }),
              _buildDrawerItem(Icons.settings_rounded, "NASTROIKI", () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
              }),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: _buildDrawerItem(Icons.logout_rounded, "LOGOUT", logout, isLogout: true),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, void Function() onTap, {bool isLogout = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: isLogout ? Colors.redAccent : Colors.white70)),
        leading: Icon(icon, color: isLogout ? Colors.redAccent : SoloColors.accent),
        onTap: onTap,
      ),
    );
  }
}