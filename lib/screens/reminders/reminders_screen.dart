import 'package:flutter/material.dart';
import '../dashboard/dashboard_screen.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  int selectedIndex = 0;

  final tabs = ["All", "Personal", "Work / Business"];

  static const Color primaryColor = Color(0xFFAD9369);

  // static const Color bgColor = Color(0xFFF5F0D3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,

        leading: Padding(
          padding: const EdgeInsets.only(left: 12),

          child: Container(
            margin: const EdgeInsets.all(6),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),

                  blurRadius: 12,

                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.black87,
                size: 18,
              ),

              onPressed: () {
                Navigator.pushReplacement(
                  context,

                  MaterialPageRoute(builder: (_) => const DashboardScreen()),
                );
              },
            ),
          ),
        ),

        title: Text(
          "Upcoming Reminders",

          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),
      ),

      /// 🔹 BODY
      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 👋 HEADER
            Text(
              "Stay Updated 🔔",

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Track upcoming subscriptions and important payments easily.",

              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 15,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 28),

            /// 🔹 FILTER CHIPS
            SizedBox(
              height: 50,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: tabs.length,

                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),

                      margin: const EdgeInsets.only(right: 12),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 13,
                      ),

                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,

                        borderRadius: BorderRadius.circular(30),

                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? primaryColor.withOpacity(0.25)
                                : Colors.black.withOpacity(0.04),

                            blurRadius: 12,

                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          tabs[index],

                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,

                            fontSize: 13.5,

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            /// 🔥 DUE SOON SECTION
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(28),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),

                    blurRadius: 14,

                    offset: const Offset(0, 6),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.redAccent.withOpacity(0.12),

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: const Icon(
                      Icons.notifications_active_rounded,

                      color: Colors.redAccent,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 16),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Due Soon",

                          style: TextStyle(
                            color: Colors.redAccent,

                            fontWeight: FontWeight.bold,

                            fontSize: 18,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          "You have multiple reminders approaching soon.",

                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// 📋 REMINDERS LIST
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),

                children: const [
                  ReminderTile(
                    title: "Netflix Subscription",
                    amount: "₹499",
                    date: "10 May",
                    due: "Due in 2 days",
                    icon: Icons.movie_rounded,
                    iconColor: Colors.red,
                  ),

                  ReminderTile(
                    title: "Figma Subscription",
                    amount: "₹449",
                    date: "10 May",
                    due: "Due in 2 days",
                    icon: Icons.design_services_rounded,
                    iconColor: Colors.black,
                  ),

                  ReminderTile(
                    title: "Spotify Premium",
                    amount: "₹179",
                    date: "12 May",
                    due: "Due in 4 days",
                    icon: Icons.music_note_rounded,
                    iconColor: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 REMINDER TILE
class ReminderTile extends StatelessWidget {
  final String title;
  final String amount;
  final String date;
  final String due;
  final IconData icon;
  final Color iconColor;

  const ReminderTile({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
    required this.due,
    required this.icon,
    required this.iconColor,
  });

  static const Color primaryColor = Color(0xFFAD9369);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),

            blurRadius: 14,

            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        children: [
          /// 🔹 ICON
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Icon(icon, color: iconColor, size: 26),
          ),

          const SizedBox(width: 18),

          /// 🔹 TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.5,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 7),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.10),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 14,
                        color: Colors.redAccent.shade200,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        due,

                        style: TextStyle(
                          color: Colors.redAccent.shade200,

                          fontSize: 11.5,

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 RIGHT SIDE
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              Text(
                amount,

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.12),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  date,

                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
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
