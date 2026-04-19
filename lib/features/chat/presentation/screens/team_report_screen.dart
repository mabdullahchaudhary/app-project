import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class TeamReportScreen extends StatefulWidget {
  const TeamReportScreen({super.key});

  @override
  State<TeamReportScreen> createState() => _TeamReportScreenState();
}

class _TeamReportScreenState extends State<TeamReportScreen> {
  final Color bgColor = const Color(0xFFF8FAFC);
  final Color primaryColor = const Color(0xFF4F46E5);
  final Color textColor = const Color(0xFF1E293B);
  final Color softText = const Color(0xFF64748B);

  // --- DUMMY REPORT DATA ---
  List<Map<String, dynamic>> reports = [
    {
      'name': 'Abdullah (You)',
      'role': 'Lead Dev',
      'color': const Color(0xFF4F46E5),
      'isMe': true,
      'yesterday': 'Completed the Call Screen UI and Dev Feed layout.',
      'today': 'Will integrate the Advanced Report logic and UI.',
      'blocker': 'None',
      'status': 'Updated 10m ago'
    },
    {
      'name': 'Waleed',
      'role': 'Backend Dev',
      'color': const Color(0xFFF59E0B),
      'isMe': false,
      'yesterday': 'Optimized the MongoDB aggregation queries.',
      'today': 'Writing REST APIs for the new Standup Report feature.',
      'blocker': 'Waiting for the exact JSON structure from Frontend.',
      'status': 'Updated 1h ago'
    },
    {
      'name': 'Maida',
      'role': 'Frontend Dev',
      'color': const Color(0xFFEC4899),
      'isMe': false,
      'yesterday': 'Fixed the Riverpod state management bug.',
      'today': 'Working on the new responsive Navigation Bar.',
      'blocker': 'None',
      'status': 'Updated 2h ago'
    },
  ];

  // --- UPDATE REPORT BOTTOM SHEET ---
  void _showUpdateSheet(int index) {
    final isEditing = index != -1;
    final yestCtrl = TextEditingController(text: isEditing ? reports[index]['yesterday'] : '');
    final todayCtrl = TextEditingController(text: isEditing ? reports[index]['today'] : '');
    final blockerCtrl = TextEditingController(text: isEditing ? reports[index]['blocker'] : '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final bottomInset = MediaQuery.of(context).viewInsets.bottom;
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.85,
            padding: EdgeInsets.only(bottom: bottomInset, top: 24, left: 24, right: 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Container(height: 5, width: 50, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)))),
                  const SizedBox(height: 24),
                  Text('Update Your Report', style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
                  Text('Manually update your tasks for the team.', style: GoogleFonts.inter(color: softText, fontSize: 14)),
                  const SizedBox(height: 24),
                  
                  _buildInputLabel('What did you do yesterday?'),
                  _buildInputField(yestCtrl),
                  const SizedBox(height: 16),
                  
                  _buildInputLabel('What will you do today?'),
                  _buildInputField(todayCtrl),
                  const SizedBox(height: 16),
                  
                  _buildInputLabel('Any Blockers? (Optional)'),
                  _buildInputField(blockerCtrl),
                  const SizedBox(height: 32),
                  
                  SizedBox(
                    width: double.infinity, height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        setState(() {
                          if (isEditing) {
                            reports[index]['yesterday'] = yestCtrl.text;
                            reports[index]['today'] = todayCtrl.text;
                            reports[index]['blocker'] = blockerCtrl.text.isEmpty ? 'None' : blockerCtrl.text;
                            reports[index]['status'] = 'Updated just now';
                          }
                        });
                        Navigator.pop(context);
                      },
                      child: Text('Save Update', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildInputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: textColor, fontSize: 14)),
    );
  }

  Widget _buildInputField(TextEditingController controller) {
    return TextField(
      controller: controller,
      maxLines: 2,
      style: GoogleFonts.inter(color: Colors.black87),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        filled: true, fillColor: const Color(0xFFF1F5F9),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Export Report Button
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: primaryColor.withAlpha(25), borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Icon(LucideIcons.downloadCloud, size: 16, color: primaryColor),
                const SizedBox(width: 8),
                Text('Export', style: GoogleFonts.inter(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ).animate().fade().slideX(begin: 0.1),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Daily Standup',
              style: GoogleFonts.plusJakartaSans(color: textColor, fontSize: 28, fontWeight: FontWeight.bold),
            ).animate().fade().slideX(begin: -0.1),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              '19 Apr 2026 • 3 Updates',
              style: GoogleFonts.inter(color: softText, fontSize: 14, fontWeight: FontWeight.w500),
            ).animate().fade(delay: 100.ms),
          ),
          const SizedBox(height: 24),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 100, left: 24, right: 24),
              itemCount: reports.length,
              itemBuilder: (context, index) {
                return _buildReportCard(reports[index], index).animate().fade(delay: Duration(milliseconds: 100 * index)).slideY(begin: 0.1);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(Map<String, dynamic> report, int index) {
    final color = report['color'] as Color;
    final isMe = report['isMe'] as bool;
    final hasBlocker = report['blocker'] != 'None';

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withAlpha(15),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: Row(
              children: [
                CircleAvatar(backgroundColor: color.withAlpha(40), child: Text(report['name'][0], style: GoogleFonts.inter(color: color, fontWeight: FontWeight.bold))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(report['name'], style: GoogleFonts.plusJakartaSans(color: textColor, fontWeight: FontWeight.bold, fontSize: 15)),
                      Text(report['role'], style: GoogleFonts.inter(color: softText, fontSize: 12)),
                    ],
                  ),
                ),
                // Agar apna post hai to Edit ka button aaye ga
                if (isMe)
                  GestureDetector(
                    onTap: () => _showUpdateSheet(index),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 5)]),
                      child: Icon(LucideIcons.edit2, size: 16, color: primaryColor),
                    ),
                  )
                else
                  Text(report['status'], style: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 11)),
              ],
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTaskRow(LucideIcons.checkCircle2, 'Yesterday', report['yesterday'], const Color(0xFF10B981)),
                const SizedBox(height: 16),
                _buildTaskRow(LucideIcons.target, 'Today', report['today'], primaryColor),
                
                if (hasBlocker) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red.shade100)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(LucideIcons.alertTriangle, size: 18, color: Colors.red.shade400),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Blocker', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.red.shade700, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text(report['blocker'], style: GoogleFonts.inter(color: Colors.red.shade900, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskRow(IconData icon, String title, String task, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 13)),
              const SizedBox(height: 4),
              Text(task, style: GoogleFonts.inter(color: const Color(0xFF475569), fontSize: 13, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}