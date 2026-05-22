import 'package:bill_reminder/screens/bills/add_edit_bill_screen.dart';
import 'package:flutter/material.dart';

import '../bills/bills_list_screen.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../../widgets/custom_drawer.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  /// 🎨 COLORS
  static const Color primaryColor = Color(0xFFAD9369);

  static const Color secondaryColor = Color(0xFFEDE3D1);

  static const Color backgroundColor = Color(0xFFF5F0D3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      /// 🔹 DRAWER
      drawer: const CustomDrawer(),

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,

        /// ☰ MENU BUTTON
        leading: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(left: 12),

              child: GestureDetector(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },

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

                  child: Icon(Icons.menu_rounded, color: Colors.black87),
                ),
              ),
            );
          },
        ),

        /// 🏠 TITLE
        title: Text(
          "Dashboard",

          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 23,
            letterSpacing: 0.4,
          ),
        ),

        /// 🔔 NOTIFICATION
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),

            child: Container(
              padding: const EdgeInsets.all(10),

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

              child: Stack(
                children: [
                  Icon(Icons.notifications_none_rounded, color: Colors.black87),

                  Positioned(
                    top: 1,
                    right: 1,

                    child: Container(
                      height: 8,
                      width: 8,

                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      /// 🔹 BODY
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 👋 GREETING
            Text(
              "Hello, Jaimin 👋",

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Track your bills and payments easily.",

              style: TextStyle(color: Colors.grey.shade600, fontSize: 15.5),
            ),

            const SizedBox(height: 28),

            /// 🔹 HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  "Monthly Overview",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),

                PopupMenuButton<String>(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  color: Colors.white,

                  itemBuilder: (context) => const [
                    PopupMenuItem(value: "Weekly", child: Text("Weekly")),

                    PopupMenuItem(value: "Monthly", child: Text("Monthly")),

                    PopupMenuItem(value: "Yearly", child: Text("Yearly")),
                  ],

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),

                          blurRadius: 10,

                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: const Row(
                      children: [
                        Text(
                          "This Month",

                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),

                        SizedBox(width: 6),

                        Icon(Icons.keyboard_arrow_down_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// 💳 TOTAL CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,

                  colors: [secondaryColor, secondaryColor.withOpacity(0.95)],
                ),

                borderRadius: BorderRadius.circular(34),

                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.15),

                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.70),

                      borderRadius: BorderRadius.circular(22),
                    ),

                    child: Text(
                      "Monthly Summary",

                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text(
                    "Total Monthly Payable",

                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "₹15,350",

                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      _statusChip(
                        icon: Icons.receipt_long_rounded,
                        label: "6 Bills",
                      ),

                      const SizedBox(width: 12),

                      _statusChip(
                        icon: Icons.schedule_rounded,
                        label: "3 Upcoming",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// 📊 MINI CARDS
            Row(
              children: [
                Expanded(
                  child: _miniCard(
                    title: "Personal",
                    amount: "₹8,250",
                    bills: "3 Bills",
                    icon: Icons.person_outline_rounded,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: _miniCard(
                    title: "Work",
                    amount: "₹7,100",
                    bills: "3 Bills",
                    icon: Icons.work_outline_rounded,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// 📅 UPCOMING HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  "Upcoming Bills",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const BillsListScreen(),
                      ),
                    );
                  },

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),

                          blurRadius: 10,

                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: const Row(
                      children: [
                        Text(
                          "View All",

                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(width: 5),

                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            /// 🧾 BILL LIST
            _billTile(
              "Netflix",
              "Personal",
              "₹499",
              "Due in 2 days",
              Colors.red,
            ),

            _billTile(
              "Insurance",
              "Personal",
              "₹1200",
              "Due in 5 days",
              primaryColor,
            ),

            _billTile(
              "Hosting",
              "Work",
              "₹899",
              "Due in 7 days",
              Colors.orange,
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      /// ➕ FAB
      floatingActionButton: Container(
        height: 66,
        width: 66,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.35),

              blurRadius: 18,

              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: FloatingActionButton(
          backgroundColor: primaryColor,
          elevation: 0,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          child: Icon(Icons.add_rounded, size: 32, color: Colors.white),

          onPressed: () {
            Navigator.push(
              context,

              MaterialPageRoute(builder: (_) => const AddEditBillScreen()),
            );
          },
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      /// 🔽 BOTTOM NAV
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
    );
  }

  /// 🔹 STATUS CHIP
  Widget _statusChip({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, size: 16, color: Colors.black87),

          const SizedBox(width: 7),

          Text(
            label,

            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  /// 🔹 MINI CARD
  Widget _miniCard({
    required String title,
    required String amount,
    required String bills,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),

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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: primaryColor),
          ),

          const SizedBox(height: 18),

          Text(
            title,

            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14.5,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            amount,

            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 26,
              color: primaryColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            bills,

            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 BILL TILE
  Widget _billTile(
    String title,
    String type,
    String amount,
    String due,
    Color iconColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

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
          /// 🔹 ICON
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Icon(Icons.receipt_long_rounded, color: iconColor, size: 24),
          ),

          const SizedBox(width: 18),

          /// 🔹 DETAILS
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

                const SizedBox(height: 6),

                Text(
                  type,

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.5,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.10),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    due,

                    style: TextStyle(
                      color: Colors.orange.shade700,

                      fontWeight: FontWeight.w600,

                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 💰 AMOUNT
          Text(
            amount,

            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
