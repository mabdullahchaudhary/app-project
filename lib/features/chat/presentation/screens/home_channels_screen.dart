import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import 'chat_arena_screen.dart';
import 'team_report_screen.dart';
import '../widgets/new_chat_bottom_sheet.dart';

class HomeChannelsScreen extends StatefulWidget {
  const HomeChannelsScreen({super.key});

  @override
  State<HomeChannelsScreen> createState() => _HomeChannelsScreenState();
}

class _HomeChannelsScreenState extends State<HomeChannelsScreen> {
  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  final List<Map<String, dynamic>> allChannels = [
    {
      'name': 'general-tech',
      'msg': 'Waleed: Next.js API route issue',
      'time': 'Now',
      'unread': 3
    },
    {
      'name': 'flutter-help',
      'msg': 'Maida: How to fix state management?',
      'time': '10m',
      'unread': 1
    },
    {
      'name': 'project-vista',
      'msg': 'You: Vercel deployment is live!',
      'time': '1h',
      'unread': 0
    },
    {
      'name': 'memes',
      'msg': 'Rukhsar sent an image',
      'time': '2h',
      'unread': 0
    },
  ];

  List<Map<String, dynamic>> filteredChannels = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredChannels = allChannels;
    _searchController.addListener(_filterChannels);
  }

  void _filterChannels() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredChannels = allChannels.where((channel) {
        return channel['name'].toString().toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 32),
              if (_searchController.text.isEmpty) _buildActiveDevelopers(),
              if (_searchController.text.isEmpty) const SizedBox(height: 32),
              _buildChannelsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                          colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
                      boxShadow: [
                        BoxShadow(
                            color: primaryColor.withAlpha(76),
                            blurRadius: 10,
                            offset: const Offset(0, 4))
                      ],
                    ),
                    child: Center(
                        child: Text('A',
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold))),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      height: 14,
                      width: 14,
                      decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          shape: BoxShape.circle,
                          border: Border.all(color: bgColor, width: 2.5)),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning,',
                      style: GoogleFonts.inter(
                          color: softText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                  Text('Abdullah',
                      style: GoogleFonts.plusJakartaSans(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ).animate().fade(duration: 400.ms).slideX(begin: -0.1),
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const TeamReportScreen()));
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade200)),
              child: const Icon(LucideIcons.barChart2,
                  size: 20, color: Color(0xFF1E293B)),
            ),
          ).animate().fade(duration: 400.ms).slideX(begin: 0.1),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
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
          ],
        ),
        child: TextField(
          controller: _searchController,
          style: GoogleFonts.inter(color: textColor),
          decoration: InputDecoration(
            hintText: 'Search channels...',
            hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
            prefixIcon: const Icon(LucideIcons.search,
                color: Color(0xFF94A3B8), size: 20),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ).animate().fade(delay: 100.ms).slideY(begin: 0.1),
    );
  }

  Widget _buildActiveDevelopers() {
    final devs = [
      {'name': 'Maida', 'color': const Color(0xFFEC4899), 'status': 'busy'},
      {'name': 'Waleed', 'color': const Color(0xFFF59E0B), 'status': 'online'},
      {'name': 'Rukhsar', 'color': const Color(0xFF10B981), 'status': 'online'},
      {'name': 'Rimsha', 'color': const Color(0xFF3B82F6), 'status': 'offline'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text('Active Squad',
              style: GoogleFonts.plusJakartaSans(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 80,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            scrollDirection: Axis.horizontal,
            itemCount: devs.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ChatArenaScreen(
                                channelName: devs[index]['name'] as String,
                                isDirectMessage: true)));
                  },
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 56,
                            width: 56,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (devs[index]['color'] as Color)
                                    .withAlpha(25),
                                border: Border.all(
                                    color: devs[index]['color'] as Color,
                                    width: 2)),
                            child: Center(
                                child: Text((devs[index]['name'] as String)[0],
                                    style: GoogleFonts.inter(
                                        color: devs[index]['color'] as Color,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold))),
                          ),
                          if (devs[index]['status'] != 'offline')
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                height: 14,
                                width: 14,
                                decoration: BoxDecoration(
                                    color: devs[index]['status'] == 'busy'
                                        ? const Color(0xFF8B5CF6)
                                        : const Color(0xFF10B981),
                                    shape: BoxShape.circle,
                                    border:
                                        Border.all(color: bgColor, width: 2.5)),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(devs[index]['name'] as String,
                          style: GoogleFonts.inter(
                              color: softText,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              )
                  .animate()
                  .fade(delay: Duration(milliseconds: 200 + (index * 100)))
                  .slideX(begin: 0.1);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildChannelsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Channels',
                  style: GoogleFonts.plusJakartaSans(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
              IconButton(
                icon: const Icon(LucideIcons.plusCircle, size: 20),
                color: primaryColor,
                onPressed: () => NewChatBottomSheet.show(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        filteredChannels.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text("No channels found.",
                    style: GoogleFonts.inter(color: softText)),
              )
            : ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredChannels.length,
                itemBuilder: (context, index) {
                  final channel = filteredChannels[index];
                  final unread = channel['unread'] as int;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 8.0),
                    leading: Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                          color: unread > 0
                              ? primaryColor.withAlpha(25)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade200)),
                      child: Icon(LucideIcons.hash,
                          color: unread > 0 ? primaryColor : softText),
                    ),
                    title: Text(channel['name'] as String,
                        style: GoogleFonts.plusJakartaSans(
                            color: textColor,
                            fontSize: 15,
                            fontWeight: unread > 0
                                ? FontWeight.bold
                                : FontWeight.w600)),
                    subtitle: Text(channel['msg'] as String,
                        style: GoogleFonts.inter(color: softText, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(channel['time'] as String,
                            style: GoogleFonts.inter(
                                color: unread > 0 ? primaryColor : softText,
                                fontSize: 12,
                                fontWeight: unread > 0
                                    ? FontWeight.w600
                                    : FontWeight.normal)),
                        const SizedBox(height: 4),
                        if (unread > 0)
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                                color: Color(0xFFEF4444),
                                shape: BoxShape.circle),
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
                                  channelName: channel['name'] as String)));
                    },
                  )
                      .animate()
                      .fade(delay: Duration(milliseconds: 100 + (index * 50)))
                      .slideY(begin: 0.1);
                },
              ),
      ],
    );
  }
}
