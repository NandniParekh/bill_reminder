import 'package:flutter/material.dart';

import '../screens/dashboard/dashboard_screen.dart';
import '../screens/bills/bills_list_screen.dart';
import '../screens/reminders/reminders_screen.dart';

/// PROFILE
import '../screens/profile/profile_screen.dart';

/// SUPPORT
import '../screens/profile/about_app_screen.dart';
import '../screens/profile/help_center_screen.dart';
import '../screens/profile/contact_support_screen.dart';
import '../screens/profile/feedback_screen.dart';
import '../screens/profile/report_problem_screen.dart';

import '../screens/profile/settings_screen.dart';
import '../screens/reports/reports_screen.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  /// COLORS
  static const Color primaryColor = Color(0xFFAD9369);

  static const Color backgroundColor = Color(0xFFF5F0D3);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: backgroundColor,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(32)),
      ),

      child: SafeArea(
        child: Column(
          children: [
            /// PROFILE SECTION
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              child: Column(
                children: [
                  /// PROFILE IMAGE
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },

                    child: Container(
                      padding: const EdgeInsets.all(4),

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        border: Border.all(
                          color: primaryColor.withOpacity(0.3),

                          width: 2,
                        ),
                      ),

                      child: const CircleAvatar(
                        radius: 42,

                        backgroundColor: primaryColor,

                        child: Icon(
                          Icons.person_rounded,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// NAME
                  const Text(
                    "Jaimin Parmar",

                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// EMAIL
                  Text(
                    "Jaimin@gmail.com",

                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Divider(color: Colors.grey.shade300),
            ),

            const SizedBox(height: 8),

            /// MENU LIST
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,

                children: [
                  /// DASHBOARD
                  _drawerItem(
                    context,
                    icon: Icons.dashboard_rounded,
                    title: "Dashboard",

                    onTap: () {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const DashboardScreen(),
                        ),
                      );
                    },
                  ),

                  /// BILLS
                  _drawerItem(
                    context,
                    icon: Icons.receipt_long_rounded,
                    title: "Bills",

                    onTap: () {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const BillsListScreen(),
                        ),
                      );
                    },
                  ),

                  /// REMINDERS
                  _drawerItem(
                    context,
                    icon: Icons.notifications_active_rounded,
                    title: "Reminders",

                    onTap: () {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const RemindersScreen(),
                        ),
                      );
                    },
                  ),

                  /// PROFILE
                  _drawerItem(
                    context,
                    icon: Icons.person_outline_rounded,
                    title: "Profile",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),

                  /// REPORTS
                  _drawerItem(
                    context,
                    icon: Icons.bar_chart_rounded,
                    title: "Reports",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ReportsScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 14),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: Divider(color: Colors.grey.shade300),
                  ),

                  const SizedBox(height: 14),

                  /// SETTINGS
                  _drawerItem(
                    context,
                    icon: Icons.settings_rounded,
                    title: "Settings",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),

                  /// NOTIFICATIONS
                  _drawerItem(
                    context,
                    icon: Icons.notifications_none_rounded,
                    title: "Notification Settings",

                    onTap: () {},
                  ),

                  const SizedBox(height: 14),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: Divider(color: Colors.grey.shade300),
                  ),

                  const SizedBox(height: 14),

                  /// ABOUT APP
                  _drawerItem(
                    context,
                    icon: Icons.info_outline_rounded,
                    title: "About App",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const AboutAppScreen(),
                        ),
                      );
                    },
                  ),

                  /// HELP CENTER
                  _drawerItem(
                    context,
                    icon: Icons.help_outline_rounded,
                    title: "Help Center",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const HelpCenterScreen(),
                        ),
                      );
                    },
                  ),

                  /// CONTACT SUPPORT
                  _drawerItem(
                    context,
                    icon: Icons.support_agent_rounded,
                    title: "Contact Support",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ContactSupportScreen(),
                        ),
                      );
                    },
                  ),

                  /// FEEDBACK
                  _drawerItem(
                    context,
                    icon: Icons.feedback_outlined,
                    title: "Feedback",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const FeedbackScreen(),
                        ),
                      );
                    },
                  ),

                  /// REPORT PROBLEM
                  _drawerItem(
                    context,
                    icon: Icons.report_problem_outlined,
                    title: "Report Problem",

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ReportProblemScreen(),
                        ),
                      );
                    },
                  ),

                  /// LOGOUT
                  _drawerItem(
                    context,
                    icon: Icons.logout_rounded,
                    title: "Logout",

                    isLogout: true,

                    onTap: () {},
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

  /// DRAWER ITEM
  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(18),

          onTap: onTap,

          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

            child: Row(
              children: [
                /// ICON BOX
                Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: isLogout
                        ? Colors.red.withOpacity(0.10)
                        : primaryColor.withOpacity(0.10),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: Icon(
                    icon,

                    color: isLogout ? Colors.redAccent : primaryColor,

                    size: 22,
                  ),
                ),

                const SizedBox(width: 16),

                /// TITLE
                Expanded(
                  child: Text(
                    title,

                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,

                      color: isLogout ? Colors.redAccent : Colors.black87,
                    ),
                  ),
                ),

                /// ARROW
                Icon(
                  Icons.arrow_forward_ios_rounded,

                  size: 16,

                  color: Colors.grey.shade500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
