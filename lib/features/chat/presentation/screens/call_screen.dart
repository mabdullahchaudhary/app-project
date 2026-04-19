import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class CallScreen extends StatefulWidget {
  final String callerName;
  final Color callerColor;
  final bool isVideoCall;

  const CallScreen({
    super.key,
    required this.callerName,
    required this.callerColor,
    this.isVideoCall = false,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  bool isMuted = false;
  bool isSpeakerOn = false;
  bool isVideoOn = false;

  @override
  void initState() {
    super.initState();
    isVideoOn = widget.isVideoCall;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Deep Slate Dark Background
      body: Stack(
        children: [
          // --- BACKGROUND BLUR EFFECT ---
          // Agar video call nahi hai, to avatar ka color background mein glow karega
          if (!isVideoOn)
            Positioned.fill(
              child: Opacity(
                opacity: 0.2,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [widget.callerColor, const Color(0xFF0F172A)],
                      center: Alignment.center,
                      radius: 1.5,
                    ),
                  ),
                ),
              ),
            ),

          // --- VIDEO PLACEHOLDER (Real WebRTC feed yahan aayegi) ---
          if (isVideoOn)
            Positioned.fill(
              child: Container(
                color: Colors.black87,
                child: Center(
                  child: Text(
                    "Remote Video Feed\n(WebRTC placeholder)",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(color: Colors.white54, fontSize: 14),
                  ),
                ),
              ).animate().fade(),
            ),

          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // --- HEADER (Caller Info) ---
                Padding(
                  padding: const EdgeInsets.only(top: 24.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(LucideIcons.lock, size: 12, color: Colors.greenAccent),
                          const SizedBox(width: 6),
                          Text('End-to-end encrypted', style: GoogleFonts.inter(color: Colors.greenAccent, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        widget.callerName,
                        style: GoogleFonts.plusJakartaSans(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                      ).animate().fade().slideY(begin: -0.2),
                      const SizedBox(height: 8),
                      Text(
                        '02:45', // Dummy Timer
                        style: GoogleFonts.jetBrainsMono(color: Colors.white70, fontSize: 16),
                      ).animate().fade(delay: 200.ms),
                    ],
                  ),
                ),

                // --- CENTER AVATAR (For Audio Calls) ---
                if (!isVideoOn)
                  Expanded(
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Glowing Ripple Effect
                          Container(
                            height: 180, width: 180,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.callerColor.withAlpha(30),
                            ),
                          ).animate(onPlay: (controller) => controller.repeat())
                           .scale(begin: const Offset(1, 1), end: const Offset(1.5, 1.5), duration: 1500.ms)
                           .fade(begin: 1, end: 0, duration: 1500.ms),
                           
                          Container(
                            height: 140, width: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.callerColor.withAlpha(60),
                            ),
                          ).animate(onPlay: (controller) => controller.repeat())
                           .scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3), duration: 1500.ms, delay: 400.ms)
                           .fade(begin: 1, end: 0, duration: 1500.ms, delay: 400.ms),

                          // Main Avatar
                          Container(
                            height: 120, width: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.callerColor,
                              boxShadow: [BoxShadow(color: widget.callerColor.withAlpha(100), blurRadius: 30, spreadRadius: 10)],
                            ),
                            child: Center(
                              child: Text(
                                widget.callerName[0],
                                style: GoogleFonts.inter(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Local Video PIP Placeholder (Agar video call hai)
                if (isVideoOn)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      margin: const EdgeInsets.only(right: 24, bottom: 24),
                      height: 160, width: 110,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: Center(child: Icon(LucideIcons.user, color: Colors.white38, size: 40)),
                    ).animate().scale(delay: 300.ms, curve: Curves.easeOutBack),
                  ),

                // --- BOTTOM CALL CONTROLS (Glassmorphism) ---
                Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, left: 24, right: 24),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(20),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white.withAlpha(30), width: 1),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Speaker Toggle
                            _buildControlButton(
                              icon: isSpeakerOn ? LucideIcons.volume2 : LucideIcons.volumeX,
                              isActive: isSpeakerOn,
                              onTap: () => setState(() => isSpeakerOn = !isSpeakerOn),
                            ),
                            
                            // Video Toggle
                            _buildControlButton(
                              icon: isVideoOn ? LucideIcons.video : LucideIcons.videoOff,
                              isActive: isVideoOn,
                              onTap: () => setState(() => isVideoOn = !isVideoOn),
                            ),

                            // Mute Toggle
                            _buildControlButton(
                              icon: isMuted ? LucideIcons.micOff : LucideIcons.mic,
                              isActive: !isMuted,
                              onTap: () => setState(() => isMuted = !isMuted),
                            ),

                            // End Call Button (Red)
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                height: 56, width: 56,
                                decoration: const BoxDecoration(
                                  color: Colors.redAccent,
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(color: Colors.redAccent, blurRadius: 15, spreadRadius: 2)],
                                ),
                                child: const Icon(LucideIcons.phoneOff, color: Colors.white, size: 24),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56, width: 56,
        decoration: BoxDecoration(
          color: isActive ? Colors.white.withAlpha(40) : Colors.black45,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: isActive ? Colors.white : Colors.white54, size: 24),
      ),
    );
  }
}