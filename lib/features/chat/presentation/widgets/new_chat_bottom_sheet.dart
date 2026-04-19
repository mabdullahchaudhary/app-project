import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class NewChatBottomSheet extends StatefulWidget {
  const NewChatBottomSheet({super.key});

  // Ek helper method taake is sheet ko kahin se bhi asani se call kiya ja sake
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Sheet ko lamba hone ki permission deta hai
      backgroundColor:
          Colors.transparent, // Background transparent for glass effect
      builder: (context) => const NewChatBottomSheet(),
    );
  }

  @override
  State<NewChatBottomSheet> createState() => _NewChatBottomSheetState();
}

class _NewChatBottomSheetState extends State<NewChatBottomSheet> {
  bool _isChannelMode = false; // Toggle between Direct Message and Channel

  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  // Squad Members (Dummy Data)
  final List<Map<String, dynamic>> contacts = [
    {'name': 'Sara', 'role': 'Frontend Dev', 'color': const Color(0xFFEC4899)},
    {'name': 'Omar', 'role': 'Backend Dev', 'color': const Color(0xFFF59E0B)},
    {
      'name': 'Nadia',
      'role': 'UI/UX Designer',
      'color': const Color(0xFF10B981)
    },
    {'name': 'Zainab', 'role': 'QA Engineer', 'color': const Color(0xFF3B82F6)},
  ];

  @override
  Widget build(BuildContext context) {
    // Keyboard open hone par sheet upar push ho jaye
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75 + bottomInset,
        padding: EdgeInsets.only(bottom: bottomInset),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            // --- Drag Handle ---
            Container(
              height: 5,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 24),

            // --- Header & Mode Toggle ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _isChannelMode ? 'New Channel' : 'New Message',
                    style: GoogleFonts.plusJakartaSans(
                        color: textColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  _buildModeToggle(),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- Search / Input Area ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  style: GoogleFonts.inter(),
                  decoration: InputDecoration(
                    hintText: _isChannelMode
                        ? 'Channel Name (e.g. flutter-squad)'
                        : 'Search developers...',
                    hintStyle: GoogleFonts.inter(color: Colors.grey.shade500),
                    border: InputBorder.none,
                    prefixIcon: Icon(
                        _isChannelMode ? LucideIcons.hash : LucideIcons.search,
                        color: Colors.grey.shade400,
                        size: 20),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // --- Contact List ---
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    leading: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (contact['color'] as Color).withOpacity(0.1),
                        border: Border.all(
                            color: contact['color'] as Color, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          (contact['name'] as String)[0],
                          style: GoogleFonts.inter(
                              color: contact['color'] as Color,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    title: Text(
                      contact['name'] as String,
                      style: GoogleFonts.plusJakartaSans(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      contact['role'] as String,
                      style: GoogleFonts.inter(color: softText, fontSize: 13),
                    ),
                    trailing: _isChannelMode
                        ? Icon(LucideIcons.circle,
                            color: Colors
                                .grey.shade300) // Checkbox for channel invite
                        : const SizedBox.shrink(),
                    onTap: () {
                      // Yahan logic aayegi chat initiate karne ki
                      Navigator.pop(context); // Sheet close karo
                    },
                  )
                      .animate()
                      .fade(delay: Duration(milliseconds: 100 * index))
                      .slideX(begin: 0.1);
                },
              ),
            ),

            // --- Floating Action Button (Only for Channel Mode) ---
            if (_isChannelMode)
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(
                      'Create Channel',
                      style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().fade().scale(),
              ),
          ],
        ),
      ),
    );
  }

  // Helper Toggle Button (Switch between DM and Channel)
  Widget _buildModeToggle() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _buildToggleBtn(LucideIcons.user, false),
          _buildToggleBtn(LucideIcons.users, true),
        ],
      ),
    );
  }

  Widget _buildToggleBtn(IconData icon, bool isChannel) {
    final isSelected = _isChannelMode == isChannel;
    return GestureDetector(
      onTap: () => setState(() => _isChannelMode = isChannel),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05), blurRadius: 5)
                ]
              : [],
        ),
        child: Icon(
          icon,
          size: 18,
          color: isSelected ? primaryColor : Colors.grey.shade400,
        ),
      ),
    );
  }
}
