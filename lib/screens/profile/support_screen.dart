import 'package:flutter/material.dart';

import 'help_center_screen.dart';
import 'contact_support_screen.dart';
import 'report_problem_screen.dart';
import 'feedback_screen.dart';
import 'about_app_screen.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  // 🎨 COLORS
  static const Color primaryColor = Color.fromARGB(255, 173, 147, 105);

  static const Color secondaryColor = Color.fromARGB(255, 105, 116, 68);

  static const Color cardColor = Color(0xFFF8F6F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,

        leading: Padding(
          padding: const EdgeInsets.only(left: 10),

          child: Container(
            margin: const EdgeInsets.all(6),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),

            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.black,
                size: 18,
              ),

              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),

        title: Text(
          "Support",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            /// 🔹 TOP SUPPORT CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [
                  /// 📝 TEXT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [
                        Text(
                          "We are here to\nhelp you! 👋",

                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),

                        SizedBox(height: 12),

                        Text(
                          "How can we assist you today? Explore support options below.",

                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 15.5,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 16),

                  /// 🎧 ICON
                  Container(
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.support_agent_rounded,
                      size: 52,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// 📋 SUPPORT OPTIONS
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),

                children: [
                  _supportTile(
                    context,
                    icon: Icons.help_outline_rounded,
                    iconColor: Colors.blue,
                    title: "Help Center",
                    subtitle: "Find answers to common questions",

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HelpCenterScreen(),
                        ),
                      );
                    },
                  ),

                  _supportTile(
                    context,
                    icon: Icons.headset_mic_outlined,
                    iconColor: Colors.green,
                    title: "Contact Support",
                    subtitle: "Get in touch with our support team",

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ContactSupportScreen(),
                        ),
                      );
                    },
                  ),

                  _supportTile(
                    context,
                    icon: Icons.report_problem_outlined,
                    iconColor: Colors.red,
                    title: "Report Problem",
                    subtitle: "Report bugs or technical issues",

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ReportProblemScreen(),
                        ),
                      );
                    },
                  ),

                  _supportTile(
                    context,
                    icon: Icons.star_border_rounded,
                    iconColor: Colors.orange,
                    title: "Feedback & Suggestions",
                    subtitle: "Share your feedback with us",

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FeedbackScreen(),
                        ),
                      );
                    },
                  ),

                  _supportTile(
                    context,
                    icon: Icons.info_outline_rounded,
                    iconColor: secondaryColor,
                    title: "About App",
                    subtitle: "App version and information",

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AboutAppScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 SUPPORT TILE
  Widget _supportTile(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),

            child: Row(
              children: [
                /// 🔹 ICON
                Container(
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Icon(icon, color: iconColor, size: 28),
                ),

                const SizedBox(width: 18),

                /// 🔹 TEXTS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        title,

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.5,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        subtitle,

                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14.5,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                /// ➜ ARROW
                Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
