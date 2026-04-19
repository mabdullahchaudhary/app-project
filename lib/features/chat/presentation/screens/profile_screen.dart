import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/theme_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  String _currentStatus = 'Online';
  bool _notificationsEnabled = true;

  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);
  final Color cardColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Profile',
          style: GoogleFonts.plusJakartaSans(
              color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
            left: 24.0,
            right: 24.0,
            top: 16.0,
            bottom: 100.0), // Bottom nav ke liye jagah
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAvatarSection(),
            const SizedBox(height: 32),
            _buildStatusSection(),
            const SizedBox(height: 40),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'General Settings',
                style: GoogleFonts.plusJakartaSans(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withAlpha(5),
                      blurRadius: 15,
                      offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: LucideIcons.moon,
                    title: 'Dark Mode',
                    trailing: Switch(
                      value: isDarkMode,
                      activeThumbColor: primaryColor,
                      onChanged: (value) {
                        ref.read(themeProvider.notifier).toggleTheme();
                      },
                    ),
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: LucideIcons.bellRing,
                    title: 'Notifications',
                    trailing: Switch(
                      value: _notificationsEnabled,
                      activeThumbColor: primaryColor,
                      onChanged: (value) {
                        setState(() => _notificationsEnabled = value);
                      },
                    ),
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: LucideIcons.database,
                    title: 'Data & Storage',
                    trailing: Icon(LucideIcons.chevronRight,
                        color: Colors.grey.shade400, size: 20),
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: LucideIcons.lock,
                    title: 'Privacy & Security',
                    trailing: Icon(LucideIcons.chevronRight,
                        color: Colors.grey.shade400, size: 20),
                    onTap: () {},
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
            const SizedBox(height: 40),
            Container(
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              child: _buildSettingTile(
                icon: LucideIcons.logOut,
                iconColor: Colors.red.shade600,
                title: 'Logout',
                titleColor: Colors.red.shade600,
                hideDivider: true,
                onTap: () {},
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                      color: primaryColor.withAlpha(76),
                      blurRadius: 20,
                      offset: const Offset(0, 10))
                ],
              ),
              child: Center(
                child: Text('A',
                    style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withAlpha(25), blurRadius: 5)
                  ]),
              child: const Icon(LucideIcons.camera,
                  size: 16, color: Color(0xFF1E293B)),
            ),
          ],
        ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
        const SizedBox(height: 16),
        Text('Abdullah',
            style: GoogleFonts.plusJakartaSans(
                color: textColor, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text('Admin & Lead Developer',
            style: GoogleFonts.inter(color: softText, fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: primaryColor.withAlpha(25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text('ADMIN PRO',
              style: GoogleFonts.inter(
                  color: primaryColor,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1)),
        ),
      ],
    );
  }

  Widget _buildStatusSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Current Status',
            style: GoogleFonts.plusJakartaSans(
                color: textColor, fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildStatusChip('Online', const Color(0xFF10B981)),
              const SizedBox(width: 12),
              _buildStatusChip('Coding', const Color(0xFF8B5CF6)),
              const SizedBox(width: 12),
              // --- NAYA STATUS: ZEN MODE ---
              _buildStatusChip('Zen Mode 🧘‍♂️', Colors.teal),
              const SizedBox(width: 12),
              _buildStatusChip('Away', const Color(0xFFF59E0B)),
            ],
          ),
        ),
      ],
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildStatusChip(String label, Color color) {
    final isSelected = _currentStatus == label;
    return GestureDetector(
      onTap: () => setState(() => _currentStatus = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withAlpha(25) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: isSelected ? color : Colors.grey.shade200, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(label,
                style: GoogleFonts.inter(
                    color: isSelected ? color : softText,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
    Color? iconColor,
    Color? titleColor,
    bool hideDivider = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: (iconColor ?? primaryColor).withAlpha(25),
            borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: iconColor ?? primaryColor, size: 20),
      ),
      title: Text(title,
          style: GoogleFonts.inter(
              color: titleColor ?? textColor,
              fontSize: 15,
              fontWeight: FontWeight.w600)),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(color: Colors.grey.shade100, height: 1, indent: 60);
  }
}
