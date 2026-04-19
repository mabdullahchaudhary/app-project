import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import 'chat_arena_screen.dart';

class DevFeedScreen extends StatefulWidget {
  const DevFeedScreen({super.key});

  @override
  State<DevFeedScreen> createState() => _DevFeedScreenState();
}

class _DevFeedScreenState extends State<DevFeedScreen> {
  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  List<Map<String, dynamic>> posts = [
    {
      'author': 'Omar',
      'role': 'Backend Dev',
      'time': '2m ago',
      'content':
          'Just deployed the new Node.js microservices. Response time dropped from 400ms to 80ms! 🚀',
      'hasCode': false,
      'code': '',
      'likes': 12,
      'isLiked': false,
      'isMe': false,
      'isEdited': false,
      'color': const Color(0xFFF59E0B),
      'comments': [
        {
          'author': 'Abdullah',
          'text': 'Bro that is insane! 🔥',
          'time': '1m ago'
        }
      ]
    },
    {
      'author': 'Sara',
      'role': 'Frontend Dev',
      'time': '15m ago',
      'content':
          'Guys, I am stuck with a weird Flutter Riverpod error. Why is my state not updating here?',
      'hasCode': true,
      'code':
          'ref.read(userProvider.notifier).updateName("Zaid");\n// UI is not rebuilding...',
      'likes': 4,
      'isLiked': false,
      'isMe': false,
      'isEdited': false,
      'color': const Color(0xFFEC4899),
      'comments': []
    },
    {
      'author': 'Ayaan',
      'role': 'UI/UX Designer',
      'time': '1h ago',
      'content':
          'Looking for a solid Flutter developer to collaborate on a FinTech app design I just finished. DM me if interested! 🎨📱',
      'hasCode': false,
      'code': '',
      'likes': 34,
      'isLiked': true,
      'isMe': false,
      'isEdited': false,
      'color': const Color(0xFF10B981),
      'comments': []
    },
  ];

  void _handleDM(String author) {
    final existingFriends = ['Sara', 'Omar', 'Nadia', 'Zainab'];

    if (author == 'Abdullah' || author == 'You' || author == 'Anonymous 👻') {
      return;
    }

    if (existingFriends.contains(author)) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  ChatArenaScreen(channelName: author, isDirectMessage: true)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(LucideIcons.checkCircle2, color: Colors.white),
              const SizedBox(width: 8),
              Text('Message request sent to $author!'),
            ],
          ),
          backgroundColor: primaryColor,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  void _toggleLike(int index) {
    HapticFeedback.lightImpact();
    setState(() {
      posts[index]['isLiked'] = !posts[index]['isLiked'];
      posts[index]['likes'] += posts[index]['isLiked'] ? 1 : -1;
    });
  }

  // --- COMMENTS BOTTOM SHEET ---
  void _showCommentsSheet(int postIndex) {
    final TextEditingController commentCtrl = TextEditingController();
    bool isGhostComment = false; // State to track anonymous comment

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return StatefulBuilder(builder: (context, setModalState) {
            final bottomInset = MediaQuery.of(context).viewInsets.bottom;
            final postComments = posts[postIndex]['comments'] as List;

            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7 + bottomInset,
                padding: EdgeInsets.only(
                    bottom: bottomInset, top: 16, left: 16, right: 16),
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
                    const SizedBox(height: 16),
                    Text('Comments (${postComments.length})',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textColor)),
                    const SizedBox(height: 16),

                    Expanded(
                      child: postComments.isEmpty
                          ? Center(
                              child: Text("No comments yet. Be the first!",
                                  style: GoogleFonts.inter(color: softText)))
                          : ListView.builder(
                              itemCount: postComments.length,
                              itemBuilder: (context, idx) {
                                final c = postComments[idx];
                                // Check if it's anonymous to give it a generic color
                                final bool isAnon =
                                    c['author'] == 'Anonymous 👻';
                                final avatarColor =
                                    isAnon ? Colors.purpleAccent : primaryColor;

                                return ListTile(
                                  leading: CircleAvatar(
                                      backgroundColor:
                                          avatarColor.withAlpha(25),
                                      child: Text(
                                          isAnon ? '👻' : c['author'][0],
                                          style: TextStyle(
                                              color: avatarColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: isAnon ? 16 : 14))),
                                  title: Row(
                                    children: [
                                      Text(c['author'],
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: isAnon
                                                  ? Colors.purpleAccent
                                                  : textColor)),
                                      const SizedBox(width: 8),
                                      Text(c['time'],
                                          style: GoogleFonts.inter(
                                              color: Colors.grey,
                                              fontSize: 11)),
                                    ],
                                  ),
                                  subtitle: Text(c['text'],
                                      style: GoogleFonts.inter(
                                          color: textColor, fontSize: 13)),
                                );
                              },
                            ),
                    ),

                    // --- ADD COMMENT INPUT (WITH GHOST MODE) ---
                    Container(
                      margin: const EdgeInsets.only(bottom: 16, top: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(24),
                        border: isGhostComment
                            ? Border.all(
                                color: Colors.purpleAccent.withAlpha(100),
                                width: 1.5)
                            : null,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                              icon: Icon(LucideIcons.ghost,
                                  color: isGhostComment
                                      ? Colors.purpleAccent
                                      : Colors.grey.shade400,
                                  size: 20),
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                setModalState(
                                    () => isGhostComment = !isGhostComment);
                              }),
                          Expanded(
                            child: TextField(
                              controller: commentCtrl,
                              style: GoogleFonts.inter(
                                  color: Colors.black87), // TEXT COLOR FIXED
                              decoration: InputDecoration(
                                  hintText: isGhostComment
                                      ? 'Comment anonymously...'
                                      : 'Add a comment...',
                                  border: InputBorder.none,
                                  hintStyle: GoogleFonts.inter(
                                      color: Colors.grey.shade500)),
                            ),
                          ),
                          IconButton(
                            icon: Icon(LucideIcons.send,
                                color: isGhostComment
                                    ? Colors.purpleAccent
                                    : primaryColor,
                                size: 20),
                            onPressed: () {
                              if (commentCtrl.text.trim().isEmpty) return;
                              setModalState(() {
                                postComments.add({
                                  'author':
                                      isGhostComment ? 'Anonymous 👻' : 'You',
                                  'text': commentCtrl.text.trim(),
                                  'time': 'Just now',
                                });
                              });
                              setState(
                                  () {}); // Update main screen comment count
                              commentCtrl.clear();
                              HapticFeedback.lightImpact();
                            },
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  // --- CREATE / EDIT POST SHEET ---
  void _showPostSheet({int? editIndex}) {
    final TextEditingController textCtrl = TextEditingController(
        text: editIndex != null ? posts[editIndex]['content'] : '');
    final TextEditingController codeCtrl = TextEditingController(
        text: editIndex != null ? posts[editIndex]['code'] : '');
    bool showCodeBox = editIndex != null ? posts[editIndex]['hasCode'] : false;

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return StatefulBuilder(builder: (context, setModalState) {
            final bottomInset = MediaQuery.of(context).viewInsets.bottom;
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.85,
                padding: EdgeInsets.only(
                    bottom: bottomInset, top: 24, left: 24, right: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(editIndex == null ? 'Create Post' : 'Edit Post',
                            style: GoogleFonts.plusJakartaSans(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: textColor)),
                        IconButton(
                            icon: const Icon(LucideIcons.x),
                            onPressed: () => Navigator.pop(context))
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: textCtrl,
                      maxLines: 4,
                      style: GoogleFonts.inter(
                          color: Colors.black87), // TEXT COLOR FIXED
                      decoration: InputDecoration(
                        hintText: "What's on your mind?",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none),
                        filled: true,
                        fillColor: const Color(0xFFF1F5F9),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Attach Code Snippet',
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold, color: textColor)),
                        Switch(
                            value: showCodeBox,
                            activeThumbColor: primaryColor,
                            onChanged: (val) =>
                                setModalState(() => showCodeBox = val))
                      ],
                    ),
                    if (showCodeBox) ...[
                      const SizedBox(height: 8),
                      Expanded(
                        child: TextField(
                          controller: codeCtrl,
                          maxLines: null,
                          style: GoogleFonts.jetBrainsMono(
                              color: const Color(0xFF38BDF8), fontSize: 13),
                          decoration: InputDecoration(
                            hintText: "// Paste your code here...",
                            hintStyle:
                                GoogleFonts.jetBrainsMono(color: Colors.grey),
                            filled: true,
                            fillColor: const Color(0xFF0F172A),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none),
                          ),
                        ),
                      )
                    ] else
                      const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16))),
                        onPressed: () {
                          if (textCtrl.text.trim().isEmpty) return;

                          setState(() {
                            if (editIndex != null) {
                              posts[editIndex]['content'] =
                                  textCtrl.text.trim();
                              posts[editIndex]['hasCode'] = showCodeBox;
                              posts[editIndex]['code'] = codeCtrl.text.trim();
                              posts[editIndex]['isEdited'] = true;
                            } else {
                              posts.insert(0, {
                                'author': 'You',
                                'role': 'Lead Dev',
                                'time': 'Just now',
                                'content': textCtrl.text.trim(),
                                'hasCode': showCodeBox,
                                'code': codeCtrl.text.trim(),
                                'likes': 0,
                                'isLiked': false,
                                'isMe': true,
                                'isEdited': false,
                                'color': primaryColor,
                                'comments': []
                              });
                            }
                          });
                          Navigator.pop(context);
                        },
                        child: Text(editIndex == null ? 'Post' : 'Update',
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          });
        });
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
                  Text('Community',
                          style: GoogleFonts.plusJakartaSans(
                              color: textColor,
                              fontSize: 28,
                              fontWeight: FontWeight.bold))
                      .animate()
                      .fade()
                      .slideX(begin: -0.1),
                  GestureDetector(
                    onTap: () => _showPostSheet(),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: primaryColor.withAlpha(25),
                          shape: BoxShape.circle),
                      child: Icon(LucideIcons.penTool,
                          size: 20, color: primaryColor),
                    ).animate().fade().slideX(begin: 0.1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.only(bottom: 100, left: 16, right: 16),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return _buildPostCard(index)
                      .animate()
                      .fade(delay: Duration(milliseconds: 100 * index))
                      .slideY(begin: 0.1);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostCard(int index) {
    final post = posts[index];
    final color = post['color'] as Color;
    final hasCode = post['hasCode'] as bool;
    final isMe = post['isMe'] as bool;
    final isEdited = post['isEdited'] as bool;
    final commentsList = post['comments'] as List;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 20,
              offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withAlpha(30),
                    border: Border.all(color: color, width: 2)),
                child: Center(
                    child: Text((post['author'] as String)[0],
                        style: GoogleFonts.inter(
                            color: color,
                            fontSize: 18,
                            fontWeight: FontWeight.bold))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(post['author'],
                            style: GoogleFonts.plusJakartaSans(
                                color: textColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        if (isEdited)
                          Padding(
                            padding: const EdgeInsets.only(left: 6.0),
                            child: Text('(Edited)',
                                style: GoogleFonts.inter(
                                    color: Colors.grey,
                                    fontSize: 10,
                                    fontStyle: FontStyle.italic)),
                          )
                      ],
                    ),
                    Text(post['role'],
                        style:
                            GoogleFonts.inter(color: softText, fontSize: 12)),
                  ],
                ),
              ),
              Text(post['time'],
                  style: GoogleFonts.inter(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
              if (isMe)
                PopupMenuButton<String>(
                  icon: Icon(LucideIcons.moreVertical,
                      size: 18, color: Colors.grey.shade500),
                  onSelected: (val) {
                    if (val == 'edit') _showPostSheet(editIndex: index);
                    if (val == 'delete') {
                      setState(() => posts.removeAt(index));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: const Text("Post deleted"),
                          backgroundColor: Colors.red.shade400));
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                        value: 'edit',
                        child: Row(children: [
                          Icon(LucideIcons.edit, size: 16),
                          SizedBox(width: 8),
                          Text('Edit')
                        ])),
                    const PopupMenuItem(
                        value: 'delete',
                        child: Row(children: [
                          Icon(LucideIcons.trash, size: 16, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: Colors.red))
                        ])),
                  ],
                )
            ],
          ),
          const SizedBox(height: 16),
          Text(post['content'],
              style: GoogleFonts.inter(
                  color: textColor, fontSize: 14, height: 1.5)),
          if (hasCode) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16)),
              child: Text(post['code'],
                  style: GoogleFonts.jetBrainsMono(
                      color: const Color(0xFF38BDF8),
                      fontSize: 13,
                      height: 1.5)),
            ),
          ],
          const SizedBox(height: 20),
          Divider(color: Colors.grey.shade100, height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => _toggleLike(index),
                    child: Row(
                      children: [
                        Icon(
                            post['isLiked']
                                ? Icons.favorite
                                : LucideIcons.heart,
                            size: 20,
                            color: post['isLiked']
                                ? Colors.redAccent
                                : Colors.grey.shade400),
                        const SizedBox(width: 6),
                        Text('${post['likes']}',
                            style: GoogleFonts.inter(
                                color: post['isLiked']
                                    ? Colors.redAccent
                                    : softText,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () => _showCommentsSheet(index),
                    child: Row(
                      children: [
                        Icon(LucideIcons.messageCircle,
                            size: 20, color: Colors.grey.shade400),
                        const SizedBox(width: 6),
                        Text('${commentsList.length}',
                            style: GoogleFonts.inter(
                                color: softText,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
              if (!isMe)
                GestureDetector(
                  onTap: () => _handleDM(post['author']),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                        color: primaryColor.withAlpha(25),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        const Icon(LucideIcons.send,
                            size: 14, color: Color(0xFF4F46E5)),
                        const SizedBox(width: 6),
                        Text('DM',
                            style: GoogleFonts.inter(
                                color: primaryColor,
                                fontSize: 13,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
