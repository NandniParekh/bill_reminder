import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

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
          "About App",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            /// 🔹 APP HEADER CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(32),

                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.15),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(
                children: [
                  /// 🔔 APP ICON
                  Container(
                    height: 110,
                    width: 110,

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,

                        colors: [primaryColor, secondaryColor],
                      ),

                      borderRadius: BorderRadius.circular(32),

                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.notifications_active_rounded,
                      size: 56,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// 📱 APP NAME
                  Text(
                    "Reminder Pro",

                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.4,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🔢 VERSION
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Text(
                      "Version 1.0.0",

                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// 📄 ABOUT APPLICATION
            _infoCard(
              icon: Icons.info_outline_rounded,
              title: "About Application",

              content:
                  "Reminder Pro helps users manage reminders, renewals, bills, services, and notifications in one smart platform.",
            ),

            /// 👨‍💻 DEVELOPER INFO
            _infoCard(
              icon: Icons.person_outline_rounded,
              title: "Developer",

              content: "Developed by Jaimin Parmar for college major project.",
            ),

            /// 🛠 TECHNOLOGIES
            _infoCard(
              icon: Icons.code_rounded,
              title: "Technologies Used",

              content: "Flutter\nDart\nFirebase\nLocal Notifications\nSQLite",
            ),

            /// ⭐ FEATURES
            _infoCard(
              icon: Icons.star_outline_rounded,
              title: "Main Features",

              content:
                  "• Smart Reminders\n"
                  "• Renewal Alerts\n"
                  "• Notification System\n"
                  "• Backup & Sync\n"
                  "• User Friendly Dashboard",
            ),

            const SizedBox(height: 28),

            /// ❤️ FOOTER
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Text(
                "Made with ❤️ using Flutter",

                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// 🔹 INFO CARD
  Widget _infoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(icon, color: primaryColor, size: 22),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Text(
                  title,

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            content,

            style: TextStyle(
              color: Colors.grey,
              height: 1.7,
              fontSize: 15.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
