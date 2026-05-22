import 'package:flutter/material.dart';

class BillDetailsScreen extends StatelessWidget {
  final String title;
  final String type;
  final String amount;
  final String frequency;
  final String dueDate;
  final String reminder;
  final String notes;

  const BillDetailsScreen({
    super.key,
    required this.title,
    required this.type,
    required this.amount,
    required this.frequency,
    required this.dueDate,
    required this.reminder,
    required this.notes,
  });

  static const Color primaryColor = Color(0xFFAD9369);

  static const Color secondaryColor = Color(0xFFEDE3D1);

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
              onPressed: () {
                Navigator.pop(context);
              },

              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.black87,
                size: 18,
              ),
            ),
          ),
        ),

        title: Text(
          "Bill Details",

          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),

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

              child: const Icon(
                Icons.edit_rounded,
                color: Colors.black87,
                size: 20,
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
          children: [
            /// 🔹 TOP HEADER CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,

                  colors: [secondaryColor, secondaryColor.withOpacity(0.92)],
                ),

                borderRadius: BorderRadius.circular(34),

                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.16),

                    blurRadius: 18,

                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                children: [
                  /// 🔹 ICON
                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),

                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.receipt_long_rounded,
                      size: 42,
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(height: 22),

                  /// 🔹 TITLE
                  Text(
                    title,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// 🔹 TYPE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.75),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      type,

                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// 🔹 AMOUNT
                  Text(
                    "Total Amount",

                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    amount,

                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// 🔹 DETAILS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),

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

              child: Column(
                children: [
                  _detailRow(
                    icon: Icons.repeat_rounded,
                    title: "Frequency",
                    value: frequency,
                  ),

                  _divider(),

                  _detailRow(
                    icon: Icons.calendar_month_rounded,
                    title: "Next Due Date",
                    value: dueDate,
                  ),

                  _divider(),

                  _detailRow(
                    icon: Icons.notifications_active_rounded,
                    title: "Reminder",
                    value: reminder,
                  ),

                  _divider(),

                  _detailRow(
                    icon: Icons.note_alt_outlined,
                    title: "Notes",
                    value: notes.isEmpty ? "-" : notes,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// 🔹 ACTION BUTTONS
            Row(
              children: [
                /// ❌ DELETE
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.red.shade300),

                      padding: const EdgeInsets.symmetric(vertical: 18),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),

                      backgroundColor: Colors.red.withOpacity(0.03),
                    ),

                    onPressed: () {},

                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.red,
                          size: 20,
                        ),

                        SizedBox(width: 8),

                        Text(
                          "Delete",

                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                /// ✅ PAID BUTTON
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,

                      backgroundColor: primaryColor,

                      padding: const EdgeInsets.symmetric(vertical: 18),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),

                    onPressed: () {},

                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(
                          Icons.check_circle_outline_rounded,
                          color: Colors.white,
                          size: 20,
                        ),

                        SizedBox(width: 8),

                        Text(
                          "Mark as Paid",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// 🔹 DETAIL ROW
  Widget _detailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        children: [
          /// 🔹 ICON
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(icon, size: 22, color: primaryColor),
          ),

          const SizedBox(width: 16),

          /// 🔹 TITLE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  value,

                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 DIVIDER
  Widget _divider() {
    return Divider(color: Colors.grey.shade200, height: 28);
  }
}
