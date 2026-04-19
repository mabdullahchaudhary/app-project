import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFFF8FAFC);
    const primaryColor = Color(0xFF4F46E5);
    const textColor = Color(0xFF1E293B);
    const softText = Color(0xFF64748B);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(LucideIcons.arrowLeft, color: textColor),
            onPressed: () => Navigator.pop(context)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(LucideIcons.keyRound, size: 60, color: primaryColor)
                    .animate()
                    .scale(duration: 500.ms),
                const SizedBox(height: 24),
                Text('Reset Password',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: textColor))
                    .animate()
                    .fade()
                    .slideY(),
                const SizedBox(height: 12),
                Text('Enter your email address and we will send you a link to reset your password.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(fontSize: 15, color: softText))
                    .animate()
                    .fade()
                    .slideY(),
                const SizedBox(height: 40),
                TextField(
                  style: GoogleFonts.inter(
                      color: textColor, fontWeight: FontWeight.w500),
                  decoration: InputDecoration(
                    hintText: 'Email Address',
                    hintStyle:
                        GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    prefixIcon:
                        const Icon(LucideIcons.mail, color: Color(0xFF94A3B8)),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                            color: primaryColor.withOpacity(0.5), width: 2)),
                  ),
                ).animate().fade(delay: 200.ms),
                const SizedBox(height: 24),
                Container(
                  height: 56,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: primaryColor,
                      boxShadow: [
                        BoxShadow(
                            color: primaryColor.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8))
                      ]),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16))),
                    child: Text('Send Reset Link',
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ).animate().fade(delay: 300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
