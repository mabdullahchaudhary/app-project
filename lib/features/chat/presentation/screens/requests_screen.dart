import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFFF8FAFC);
    const textColor = Color(0xFF1E293B);
    const softText = Color(0xFF64748B);

    final requests = [
      {
        'name': 'Ayaan',
        'role': 'Backend Dev',
        'color': const Color(0xFF8B5CF6)
      },
      {'name': 'Mira', 'role': 'Flutter Dev', 'color': const Color(0xFF14B8A6)},
    ];

    return Scaffold(
      backgroundColor: bgColor,
      // --- NAYA APPBAR BACK BUTTON KE SATH ---
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Message Requests',
                style: GoogleFonts.plusJakartaSans(
                    color: textColor,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ).animate().fade().slideX(begin: -0.1),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Pending approvals for direct messages',
                style: GoogleFonts.inter(color: softText, fontSize: 14),
              ).animate().fade(delay: 100.ms),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final req = requests[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 8.0),
                    leading: Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (req['color'] as Color).withAlpha(25),
                        border:
                            Border.all(color: req['color'] as Color, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          (req['name'] as String)[0],
                          style: GoogleFonts.inter(
                              color: req['color'] as Color,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    title: Text(
                      req['name'] as String,
                      style: GoogleFonts.plusJakartaSans(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      req['role'] as String,
                      style: GoogleFonts.inter(color: softText, fontSize: 13),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.xCircle,
                              color: Colors.redAccent),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(LucideIcons.checkCircle2,
                              color: Color(0xFF10B981)),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fade(delay: Duration(milliseconds: 200 + (index * 100)))
                      .slideY(begin: 0.1);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
