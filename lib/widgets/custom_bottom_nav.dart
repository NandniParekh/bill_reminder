import 'package:flutter/material.dart';
import '../screens/bills/bills_list_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/reminders/reminders_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
  });

  // 🎨 COLORS
  static const Color primaryColor = Color(0xFFAD9369);
  static const Color inactiveColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            /// 🏠 HOME
            IconButton(
              icon: Icon(
                Icons.home_outlined,
                color: currentIndex == 0
                    ? primaryColor
                    : inactiveColor,
              ),
              onPressed: () {
                if (currentIndex != 0) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardScreen(),
                    ),
                  );
                }
              },
            ),

            /// 📋 BILLS
            IconButton(
              icon: Icon(
                Icons.list_alt,
                color: currentIndex == 1
                    ? primaryColor
                    : inactiveColor,
              ),
              onPressed: () {
                if (currentIndex != 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BillsListScreen(),
                    ),
                  );
                }
              },
            ),

            const SizedBox(width: 40),

            /// 🔔 REMINDERS
            IconButton(
              icon: Icon(
                Icons.notifications_none,
                color: currentIndex == 2
                    ? primaryColor
                    : inactiveColor,
              ),
              onPressed: () {
                if (currentIndex != 2) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RemindersScreen(),
                    ),
                  );
                }
              },
            ),

            /// 👤 PROFILE
            IconButton(
              icon: Icon(
                Icons.person_outline,
                color: currentIndex == 3
                    ? primaryColor
                    : inactiveColor,
              ),
              onPressed: () {
                if (currentIndex != 3) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}