import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatArenaScreen extends StatefulWidget {
  final String channelName;
  final bool isDirectMessage;

  const ChatArenaScreen({
    super.key,
    required this.channelName,
    this.isDirectMessage = false,
  });

  @override
  State<ChatArenaScreen> createState() => _ChatArenaScreenState();
}

class _ChatArenaScreenState extends State<ChatArenaScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _msgController = TextEditingController();

  bool _isGhostMode = false;
  Map<String, dynamic>? _replyingToMessage;

  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  List<Map<String, dynamic>> messages = [
    {
      'sender': 'Maida',
      'text': 'Hey! Are you free?',
      'isMe': false,
      'type': 'text',
      'liked': false,
      'isGhost': false
    },
    {
      'sender': 'You',
      'text': 'Yes, tell me. Whats up?',
      'isMe': true,
      'type': 'text',
      'liked': false,
      'isGhost': false
    },
  ];

  // --- PERFORMANCE: DISPOSE METHOD ADDED TO PREVENT MEMORY LEAKS ---
  @override
  void dispose() {
    _scrollController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  void _onSwipeToReply(Map<String, dynamic> message) {
    HapticFeedback.mediumImpact();
    setState(() {
      _replyingToMessage = message;
    });
  }

  void _sendMessage() {
    if (_msgController.text.trim().isEmpty) return;

    HapticFeedback.heavyImpact();

    setState(() {
      messages.add({
        'sender': _isGhostMode ? 'Anonymous 👻' : 'You',
        'text': _msgController.text.trim(),
        'isMe': true,
        'type': 'text',
        'liked': false,
        'isGhost': _isGhostMode,
        'replyTo': _replyingToMessage,
      });
      _msgController.clear();
      _replyingToMessage = null;
    });

    Future.delayed(const Duration(milliseconds: 50), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  // --- PERFORMANCE: Isolated Dialog into its own method to handle its own controller lifecycle ---
  void _showCodeEditorDialog() {
    showDialog(
        context: context,
        builder: (context) => _CodeEditorDialog(
              primaryColor: primaryColor,
              onSend: (code) {
                setState(() {
                  messages.add({
                    'sender': _isGhostMode ? 'Anonymous 👻' : 'You',
                    'text': code,
                    'isMe': true,
                    'type': 'code',
                    'liked': false,
                    'isGhost': _isGhostMode,
                    'replyTo': _replyingToMessage,
                  });
                  _replyingToMessage = null;
                });
                Future.delayed(
                    const Duration(milliseconds: 100),
                    () => _scrollController.jumpTo(
                        _scrollController.position.maxScrollExtent + 200));
              },
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(context, primaryColor, textColor, softText),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                final isMe = msg['isMe'] as bool? ?? false;
                final isCode = msg['type'] == 'code';
                final isGhost = msg['isGhost'] as bool? ?? false;
                final isLiked = msg['liked'] as bool? ?? false;
                final text = msg['text'] as String? ?? '';
                final sender = msg['sender'] as String? ?? '';
                final replyTo = msg['replyTo'] as Map<String, dynamic>?;

                return Dismissible(
                  key: UniqueKey(),
                  direction: isMe
                      ? DismissDirection.endToStart
                      : DismissDirection.startToEnd,
                  confirmDismiss: (direction) async {
                    _onSwipeToReply(msg);
                    return false;
                  },
                  background: _buildSwipeBackground(
                      Alignment.centerLeft, const EdgeInsets.only(left: 16)),
                  secondaryBackground: _buildSwipeBackground(
                      Alignment.centerRight, const EdgeInsets.only(right: 16)),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: isCode
                        ? _buildCodeSnippet(text, isMe, primaryColor)
                        : _buildChatBubble(
                            index,
                            text,
                            sender,
                            isMe,
                            isLiked,
                            isGhost,
                            replyTo,
                            primaryColor,
                            textColor,
                            softText),
                  ),
                );
              },
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_replyingToMessage != null) _buildReplyPreview(),
              _buildMessageInput(primaryColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSwipeBackground(Alignment alignment, EdgeInsets padding) {
    return Padding(
      padding: padding,
      child: Align(
        alignment: alignment,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Colors.black.withAlpha(10), shape: BoxShape.circle),
          child: const Icon(LucideIcons.reply, color: Colors.grey, size: 20),
        ),
      ),
    );
  }

  Widget _buildReplyPreview() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: primaryColor, width: 4)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.reply, size: 16, color: primaryColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Replying to ${_replyingToMessage!['sender']}",
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                        fontSize: 13)),
                const SizedBox(height: 4),
                Text(_replyingToMessage!['text'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(color: softText, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.x, size: 16, color: Colors.grey),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => setState(() => _replyingToMessage = null),
          )
        ],
      ),
    ).animate().slideY(begin: 1.0, duration: 200.ms).fade();
  }

  // --- UI Builder Methods Omitted for Brevity (They remain same, except Input Area) ---
  AppBar _buildAppBar(
      BuildContext context, Color primary, Color text, Color soft) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: text),
          onPressed: () => Navigator.pop(context)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: primary.withAlpha(25),
                borderRadius: BorderRadius.circular(10)),
            child: Icon(
                widget.isDirectMessage ? LucideIcons.user : LucideIcons.hash,
                size: 18,
                color: primary),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.channelName,
                  style: GoogleFonts.plusJakartaSans(
                      color: text, fontSize: 16, fontWeight: FontWeight.bold)),
              Text(widget.isDirectMessage ? 'Online' : '4 members online',
                  style: GoogleFonts.inter(
                      color: const Color(0xFF10B981),
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
            icon: Icon(LucideIcons.phone, color: text, size: 20),
            onPressed: () {}),
        IconButton(
            icon: Icon(LucideIcons.video, color: text, size: 22),
            onPressed: () {}),
        const SizedBox(width: 8),
      ],
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1)),
    );
  }

  Widget _buildChatBubble(
      int index,
      String text,
      String sender,
      bool isMe,
      bool isLiked,
      bool isGhost,
      Map<String, dynamic>? replyTo,
      Color primary,
      Color textC,
      Color soft) {
    final bubbleColor =
        isMe ? (isGhost ? const Color(0xFF334155) : primary) : Colors.white;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!widget.isDirectMessage && (!isMe || isGhost)) ...[
            Text(sender,
                style: GoogleFonts.inter(
                    fontSize: 12,
                    color: isGhost ? Colors.grey : soft,
                    fontWeight: isGhost ? FontWeight.bold : FontWeight.w600)),
            const SizedBox(height: 4),
          ],
          GestureDetector(
            onDoubleTap: () {
              HapticFeedback.mediumImpact();
              setState(() => messages[index]['liked'] =
                  !(messages[index]['liked'] as bool? ?? false));
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  constraints: const BoxConstraints(maxWidth: 280),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(20),
                      topRight: const Radius.circular(20),
                      bottomLeft: Radius.circular(isMe ? 20 : 4),
                      bottomRight: Radius.circular(isMe ? 4 : 20),
                    ),
                    boxShadow: [
                      if (!isMe)
                        BoxShadow(
                            color: Colors.black.withAlpha(8),
                            blurRadius: 10,
                            offset: const Offset(0, 4)),
                      if (isMe)
                        BoxShadow(
                            color: bubbleColor.withAlpha(50),
                            blurRadius: 10,
                            offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (replyTo != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(25),
                            borderRadius: BorderRadius.circular(8),
                            border: Border(
                                left: BorderSide(
                                    color: isMe ? Colors.white : primaryColor,
                                    width: 3)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(replyTo['sender'] ?? '',
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      color: isMe ? Colors.white : primaryColor,
                                      fontSize: 12)),
                              const SizedBox(height: 2),
                              Text(replyTo['text'] ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                      color: isMe ? Colors.white70 : softText,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                      Text(text,
                          style: GoogleFonts.inter(
                              color: isMe ? Colors.white : textC,
                              fontSize: 14,
                              height: 1.4)),
                    ],
                  ),
                ),
                if (isLiked)
                  Positioned(
                    bottom: -10,
                    right: isMe ? 10 : -10,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 5)
                          ]),
                      child: const Icon(Icons.favorite,
                          color: Colors.redAccent, size: 16),
                    )
                        .animate()
                        .scale(duration: 400.ms, curve: Curves.elasticOut),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeSnippet(String code, bool isMe, Color primary) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withAlpha(25),
                  blurRadius: 10,
                  offset: const Offset(0, 4))
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: const BoxDecoration(
                  color: Color(0xFF1E293B),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('dart',
                      style: GoogleFonts.jetBrainsMono(
                          color: Colors.grey.shade400, fontSize: 12)),
                  InkWell(
                      onTap: () {
                        HapticFeedback.selectionClick();
                      },
                      child: Icon(LucideIcons.copy,
                          color: Colors.grey.shade400, size: 14)),
                ],
              ),
            ),
            Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(code,
                    style: GoogleFonts.jetBrainsMono(
                        color: const Color(0xFF38BDF8),
                        fontSize: 13,
                        height: 1.5))),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(Color primary) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 24),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(
            color: Colors.black.withAlpha(8),
            blurRadius: 20,
            offset: const Offset(0, -5))
      ]),
      child: SafeArea(
        child: Row(
          children: [
            if (!widget.isDirectMessage)
              IconButton(
                icon: Icon(LucideIcons.ghost,
                    color: _isGhostMode
                        ? Colors.purpleAccent
                        : Colors.grey.shade400,
                    size: 24),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  setState(() => _isGhostMode = !_isGhostMode);
                },
              ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(24),
                  border: _isGhostMode && !widget.isDirectMessage
                      ? Border.all(
                          color: Colors.purpleAccent.withAlpha(100), width: 1.5)
                      : null,
                ),
                // PERFORMANCE FIX: setState removed from TextField
                child: TextField(
                  controller: _msgController,
                  style: GoogleFonts.inter(color: Colors.black87),
                  decoration: InputDecoration(
                    hintText: _isGhostMode && !widget.isDirectMessage
                        ? 'Type anonymously...'
                        : 'Type a message...',
                    hintStyle: GoogleFonts.inter(color: Colors.grey.shade500),
                    border: InputBorder.none,
                    suffixIcon: IconButton(
                      icon: Icon(LucideIcons.code,
                          color: Colors.grey.shade400, size: 20),
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        _showCodeEditorDialog();
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // PERFORMANCE FIX: ValueListenableBuilder prevents full screen rebuild on typing!
            ValueListenableBuilder<TextEditingValue>(
                valueListenable: _msgController,
                builder: (context, value, child) {
                  final isTyping = value.text.trim().isNotEmpty;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 48,
                    width: isTyping ? 48 : 0,
                    decoration: BoxDecoration(
                      color: (_isGhostMode && !widget.isDirectMessage)
                          ? Colors.purpleAccent
                          : primary,
                      shape: BoxShape.circle,
                      boxShadow: isTyping
                          ? [
                              BoxShadow(
                                  color:
                                      ((_isGhostMode && !widget.isDirectMessage)
                                              ? Colors.purpleAccent
                                              : primary)
                                          .withAlpha(76),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4))
                            ]
                          : [],
                    ),
                    child: isTyping
                        ? IconButton(
                            icon: const Icon(LucideIcons.send,
                                color: Colors.white, size: 18),
                            onPressed: _sendMessage)
                        : const SizedBox.shrink(),
                  );
                }),
          ],
        ),
      ),
    );
  }
}

// --- PERFORMANCE FIX: Dedicated Stateful Widget for Code Dialog ---
class _CodeEditorDialog extends StatefulWidget {
  final Color primaryColor;
  final Function(String) onSend;
  const _CodeEditorDialog({required this.primaryColor, required this.onSend});

  @override
  State<_CodeEditorDialog> createState() => _CodeEditorDialogState();
}

class _CodeEditorDialogState extends State<_CodeEditorDialog> {
  final TextEditingController _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF0F172A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Insert Code Snippet',
                    style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                IconButton(
                    icon: const Icon(LucideIcons.x, color: Colors.white),
                    onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12)),
                child: TextField(
                  controller: _codeCtrl,
                  maxLines: null,
                  style: GoogleFonts.jetBrainsMono(
                      color: const Color(0xFF38BDF8), fontSize: 13),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Paste your code or JSON here...',
                      hintStyle: GoogleFonts.jetBrainsMono(
                          color: Colors.grey.shade600)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              onPressed: () {
                if (_codeCtrl.text.trim().isNotEmpty) {
                  widget.onSend(_codeCtrl.text.trim());
                }
                Navigator.pop(context);
              },
              child: Text('Send Snippet',
                  style: GoogleFonts.inter(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
