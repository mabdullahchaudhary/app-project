import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Same Premium Palette
    const bgColor = Color(0xFFF8FAFC);
    const cardColor = Colors.white;
    const primaryColor = Color(0xFF4F46E5);
    const secondaryColor = Color(0xFF7C3AED);
    const textColor = Color(0xFF1E293B);
    const softText = Color(0xFF64748B);
    const inputBg = Color(0xFFF1F5F9);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Icon ---
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: primaryColor.withOpacity(0.15),
                            blurRadius: 30,
                            offset: const Offset(0, 10))
                      ],
                    ),
                    child: const Icon(LucideIcons.userPlus,
                        size: 40, color: primaryColor),
                  )
                      .animate()
                      .scale(duration: 500.ms, curve: Curves.easeOutBack),
                ),
                const SizedBox(height: 24),

                // --- Title ---
                Text(
                  'Create Account',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                      letterSpacing: -0.5),
                ).animate().fade(delay: 100.ms).slideY(begin: 0.1),
                const SizedBox(height: 8),
                Text(
                  'Join DevTalk to connect with developers.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: softText),
                ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                const SizedBox(height: 32),

                // --- Form Card ---
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 24,
                          offset: const Offset(0, 8))
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildPremiumTextField('Full Name', LucideIcons.user,
                          inputBg, primaryColor, textColor),
                      const SizedBox(height: 16),
                      _buildPremiumTextField('Email Address', LucideIcons.mail,
                          inputBg, primaryColor, textColor),
                      const SizedBox(height: 16),
                      _buildPremiumTextField('Password', LucideIcons.lock,
                          inputBg, primaryColor, textColor,
                          isPassword: true),
                      const SizedBox(height: 32),

                      // --- Signup Button ---
                      Container(
                        height: 56,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                              colors: [primaryColor, secondaryColor]),
                          boxShadow: [
                            BoxShadow(
                                color: primaryColor.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 8))
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            // Yahan se Verification Screen par jayenge
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text(
                            'Create Account',
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPremiumTextField(
      String hint, IconData icon, Color bg, Color primary, Color textC,
      {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: GoogleFonts.inter(color: textC, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(
            color: const Color(0xFF94A3B8), fontWeight: FontWeight.w400),
        prefixIcon: Icon(icon, color: const Color(0xFF94A3B8), size: 22),
        filled: true,
        fillColor: bg,
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: primary.withOpacity(0.5), width: 2)),
      ),
    );
  }
}
