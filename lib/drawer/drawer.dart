// lib/widgets/app_drawer.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final String userName = "Sohel Das";
    final String userEmail = "soheldas3210@gmail.com";

    return Drawer(
      child: Container(
        color: isDark ? Colors.grey[900] : Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // === Drawer Header ===
            UserAccountsDrawerHeader(
              accountName: Text(
                userName,
                style: GoogleFonts.hindSiliguri(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,

                ),
              ),
              accountEmail: Text(
                userEmail,
                style: GoogleFonts.hindSiliguri(color: Colors.white70),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  userName.isNotEmpty ? userName[0] : "আ",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [Colors.teal.shade900, Colors.teal.shade800]
                      : [Colors.teal, Colors.teal.shade700],
                ),
              ),
            ),

            // === Menu Items ===
            _buildMenuItem(
              context: context,
              icon: Icons.home_outlined,
              title: "হোম",
              subtitle: "Home",
              route: '/home',
            ),
            _buildMenuItem(
              context: context,
              icon: Icons.note_alt_outlined,
              title: "আমার নোটস",
              subtitle: "My Notes",
              route: '/notes',
            ),
            // _buildMenuItem(
            //   context: context,
            //   icon: Icons.archive_outlined,
            //   title: "আর্কাইভ",
            //   subtitle: "Archive",
            //   route: '/archive',
            // ),
            // _buildMenuItem(
            //   context: context,
            //   icon: Icons.delete_outline,
            //   title: "ট্র্যাশ",
            //   subtitle: "Trash",
            //   route: '/trash',
            // ),

            const Divider(height: 32, thickness: 1),

            _buildMenuItem(
              context: context,
              icon: Icons.settings_outlined,
              title: "সেটিংস",
              subtitle: "Settings",
              route: '/settings',
            ),
            _buildMenuItem(
              context: context,
              icon: isDark ? Icons.light_mode : Icons.dark_mode,
              title: isDark ? "লাইট মোড" : "ডার্ক মোড",
              subtitle: isDark ? "Light Mode" : "Dark Mode",
              onTap: () {
                // ডার্ক মোড টগল করার জন্য আপনার লজিক যোগ করুন
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ThemeScreen()),
                );
              },
            ),
            _buildMenuItem(
              context: context,
              icon: Icons.help_outline,
              title: "সাহায্য",
              subtitle: "Help",
              route: '/help',
            ),
            _buildMenuItem(
              context: context,
              icon: Icons.info_outline,
              title: "অ্যাপ সম্পর্কে",
              subtitle: "About",
              onTap: () => _showAboutDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  // === Reusable Menu Item ===
  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    String? route,
    VoidCallback? onTap,
  }) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      leading: Icon(icon, color: isDark ? Colors.tealAccent : Colors.teal),
      title: Text(
        title,
        style: GoogleFonts.hindSiliguri(
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.hindSiliguri(
          fontSize: 12,
          color: isDark ? Colors.grey[400] : Colors.grey[600],
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap ?? () {
        Navigator.pop(context);
        if (route != null) {
          Navigator.pushNamed(context, route);
        }
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
    );
  }

  // === About Dialog ===
  void _showAboutDialog(BuildContext context) {
    Navigator.pop(context);
    showAboutDialog(
      context: context,
      applicationName: "স্মার্ট নোট বিডি",
      applicationVersion: "v1.0.0",
      applicationIcon: const Icon(Icons.note_alt, size: 50, color: Colors.teal),
      children: [
        Text(
          "আপনার দৈনন্দিন নোট, চিন্তা এবং কাজের তালিকা সংরক্ষণ করুন।",
          style: GoogleFonts.hindSiliguri(),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        const Text("Developed by Sohel Das",style: TextStyle(
          color: Colors.teal,
        ),),
        const SizedBox(height: 4),
        const Text("© 2025 | Smart Note BD"),

      ],
    );
  }
}