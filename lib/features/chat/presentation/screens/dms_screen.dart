import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import 'chat_arena_screen.dart';
import '../widgets/new_chat_bottom_sheet.dart';
import 'requests_screen.dart';
import 'call_screen.dart';

class DmsScreen extends StatefulWidget {
  const DmsScreen({super.key});

  @override
  State<DmsScreen> createState() => _DmsScreenState();
}

class _DmsScreenState extends State<DmsScreen> {
  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  final List<Map<String, dynamic>> allDms = [
    {
      'name': 'Maida',
      'msg': 'Typing...',
      'time': 'Just now',
      'unread': 2,
      'color': const Color(0xFFEC4899),
      'isTyping': true,
      'status': 'online'
    },
    {
      'name': 'Waleed',
      'msg': 'Bro, API connect ho gayi hai check karo.',
      'time': '10m',
      'unread': 1,
      'color': const Color(0xFFF59E0B),
      'isTyping': false,
      'status': 'online'
    },
    {
      'name': 'Rukhsar',
      'msg': 'Presentation kal subah 9 baje hai.',
      'time': '1h',
      'unread': 0,
      'color': const Color(0xFF10B981),
      'isTyping': false,
      'status': 'offline'
    },
    {
      'name': 'Rimsha',
      'msg': 'Flutter flow use karein ya manual code?',
      'time': 'Yesterday',
      'unread': 0,
      'color': const Color(0xFF3B82F6),
      'isTyping': false,
      'status': 'offline'
    },
  ];

  // PERFORMANCE: Using ValueNotifier for Search prevents full screen rebuilds
  final ValueNotifier<List<Map<String, dynamic>>> _filteredDmsNotifier =
      ValueNotifier([]);
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredDmsNotifier.value = allDms;
    _searchController.addListener(_filterDms);
  }

  void _filterDms() {
    final query = _searchController.text.toLowerCase();
    _filteredDmsNotifier.value = allDms.where((dm) {
      final name = (dm['name'] as String? ?? '').toLowerCase();
      return name.contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _filteredDmsNotifier.dispose();
    super.dispose();
  }

  void _showUserProfile(BuildContext context, Map<String, dynamic> chat) {
    final color = chat['color'] as Color? ?? Colors.grey;
    final name = chat['name'] as String? ?? 'User';

    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 350,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Container(
                      height: 5,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10))),
                  const SizedBox(height: 32),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withAlpha(50),
                        border: Border.all(color: color, width: 3)),
                    child: Center(
                      child: Text(name.isNotEmpty ? name[0] : 'U',
                          style: GoogleFonts.inter(
                              color: color,
                              fontSize: 32,
                              fontWeight: FontWeight.bold)),
                    ),
                  )
                      .animate()
                      .scale(duration: 400.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 16),
                  Text(name,
                      style: GoogleFonts.plusJakartaSans(
                          color: const Color(0xFF1E293B),
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  Text('Senior Developer',
                      style: GoogleFonts.inter(
                          color: const Color(0xFF64748B), fontSize: 14)),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildProfileAction(LucideIcons.messageSquare, 'Message',
                          const Color(0xFF4F46E5), () {
                        Navigator.pop(context);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ChatArenaScreen(
                                    channelName: name, isDirectMessage: true)));
                      }),
                      _buildProfileAction(LucideIcons.phone, 'Audio Call',
                          const Color(0xFF10B981), () {
                        Navigator.pop(context);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CallScreen(
                                    callerName: name,
                                    callerColor: color,
                                    isVideoCall: false)));
                      }),
                      _buildProfileAction(LucideIcons.video, 'Video Call',
                          const Color(0xFF3B82F6), () {
                        Navigator.pop(context);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CallScreen(
                                    callerName: name,
                                    callerColor: color,
                                    isVideoCall: true)));
                      }),
                    ],
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          );
        });
  }

  Widget _buildProfileAction(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withAlpha(25), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24)),
          const SizedBox(height: 8),
          Text(label,
              style: GoogleFonts.inter(
                  color: const Color(0xFF64748B),
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Direct Messages',
                          style: GoogleFonts.plusJakartaSans(
                              color: textColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold))
                      .animate()
                      .fade()
                      .slideX(begin: -0.1),
                  GestureDetector(
                    onTap: () => NewChatBottomSheet.show(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: primaryColor.withAlpha(25),
                          shape: BoxShape.circle),
                      child:
                          Icon(LucideIcons.edit, size: 20, color: primaryColor),
                    ).animate().fade().slideX(begin: 0.1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withAlpha(5),
                          blurRadius: 10,
                          offset: const Offset(0, 4))
                    ]),
                child: TextField(
                  controller: _searchController,
                  style: GoogleFonts.inter(color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Search devs...',
                    hintStyle:
                        GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    prefixIcon: const Icon(LucideIcons.search,
                        color: Color(0xFF94A3B8), size: 20),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ).animate().fade(delay: 100.ms).slideY(begin: 0.1),
            ),
            const SizedBox(height: 16),

            // ValueListenableBuilder isolates rebuilds to just this section
            ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, child) {
                  if (value.text.isNotEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const RequestsScreen())),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: Colors.orange.shade200, width: 1)),
                        child: Row(
                          children: [
                            Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                    color: Colors.orange,
                                    shape: BoxShape.circle),
                                child: const Icon(LucideIcons.userPlus,
                                    color: Colors.white, size: 18)),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Message Requests',
                                      style: GoogleFonts.plusJakartaSans(
                                          color: Colors.orange.shade900,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14)),
                                  Text('Tap to view pending approvals',
                                      style: GoogleFonts.inter(
                                          color: Colors.orange.shade700,
                                          fontSize: 12)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(12)),
                              child: Text('2 New',
                                  style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12)),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fade(delay: 150.ms).slideY(begin: 0.1),
                  );
                }),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text('Recent Conversations',
                  style: GoogleFonts.plusJakartaSans(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 8),

            // PERFORMANCE: ValueListenableBuilder replaces setState
            Expanded(
              child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                  valueListenable: _filteredDmsNotifier,
                  builder: (context, filteredList, child) {
                    if (filteredList.isEmpty) {
                      return Center(
                          child: Text("No devs found",
                              style: GoogleFonts.inter(color: softText)));
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 100),
                      itemCount: filteredList.length,
                      itemExtent:
                          76.0, // PERFORMANCE FIX: O(1) Scroll Calculation
                      itemBuilder: (context, index) {
                        final chat = filteredList[index];
                        final unread = chat['unread'] as int? ?? 0;
                        final isTyping = chat['isTyping'] as bool? ?? false;
                        final status = chat['status'] as String? ?? 'offline';
                        final name = chat['name'] as String? ?? 'User';
                        final msgText = chat['msg'] as String? ?? '';
                        final time = chat['time'] as String? ?? '';
                        final color = chat['color'] as Color? ?? Colors.grey;

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 24.0, vertical: 8.0),
                          leading: GestureDetector(
                            onTap: () => _showUserProfile(context, chat),
                            child: Stack(
                              children: [
                                Container(
                                  height: 52,
                                  width: 52,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: color.withAlpha(25),
                                      border:
                                          Border.all(color: color, width: 2)),
                                  child: Center(
                                      child: Text(
                                          name.isNotEmpty ? name[0] : 'U',
                                          style: GoogleFonts.inter(
                                              color: color,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold))),
                                ),
                                if (status == 'online')
                                  Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                          height: 14,
                                          width: 14,
                                          decoration: BoxDecoration(
                                              color: const Color(0xFF10B981),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: bgColor,
                                                  width: 2.5)))),
                              ],
                            ),
                          ),
                          title: Text(name,
                              style: GoogleFonts.plusJakartaSans(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: unread > 0
                                      ? FontWeight.bold
                                      : FontWeight.w600)),
                          subtitle: isTyping
                              ? Text(msgText,
                                      style: GoogleFonts.inter(
                                          color: primaryColor,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          fontStyle: FontStyle.italic))
                                  .animate(
                                      onPlay: (controller) =>
                                          controller.repeat(reverse: true))
                                  .fade(duration: 800.ms)
                              : Text(msgText,
                                  style: GoogleFonts.inter(
                                      color: softText, fontSize: 13),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(time,
                                  style: GoogleFonts.inter(
                                      color:
                                          unread > 0 ? primaryColor : softText,
                                      fontSize: 12,
                                      fontWeight: unread > 0
                                          ? FontWeight.w600
                                          : FontWeight.normal)),
                              const SizedBox(height: 6),
                              if (unread > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: primaryColor,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Text('$unread',
                                      style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold)),
                                ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ChatArenaScreen(
                                        channelName: name,
                                        isDirectMessage: true)));
                          },
                        );
                      },
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
