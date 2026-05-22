import 'package:flutter/material.dart';
import '../../widgets/custom_bottom_nav.dart';
import 'bill_details_screen.dart';

class BillsListScreen extends StatefulWidget {
  const BillsListScreen({super.key});

  @override
  State<BillsListScreen> createState() => _BillsListScreenState();
}

class _BillsListScreenState extends State<BillsListScreen> {
  /// 🎨 COLORS
  static const Color primaryColor = Color(0xFFAD9369);

  // static const Color backgroundColor = Color(0xFFF5F0D3);

  static const Color greyText = Color(0xFF8E8E93);

  /// 🔍 SEARCH
  bool isSearching = false;

  final TextEditingController searchController = TextEditingController();

  /// 🎯 FILTER
  int selectedFilter = 0;

  final filters = ["All", "Personal", "Business"];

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

        /// 🔍 TITLE / SEARCH
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),

          child: isSearching
              /// SEARCH FIELD
              ? Container(
                  key: const ValueKey(1),

                  height: 50,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),

                        blurRadius: 12,

                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: TextField(
                    controller: searchController,

                    autofocus: true,

                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),

                    decoration: InputDecoration(
                      hintText: "Search bills...",

                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,

                        fontSize: 14.5,
                      ),

                      border: InputBorder.none,

                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: Colors.grey,
                      ),

                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                setState(() {
                                  searchController.clear();
                                });
                              },

                              icon: const Icon(Icons.close_rounded, size: 20),
                            )
                          : null,

                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),

                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                )
              /// TITLE
              : Text(
                  "Bills",

                  key: ValueKey(2),

                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w700,
                    fontSize: 23,
                    letterSpacing: 0.4,
                  ),
                ),
        ),

        /// 🔍 SEARCH BUTTON
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),

            child: GestureDetector(
              onTap: () {
                setState(() {
                  if (!isSearching) {
                    isSearching = true;
                  } else {
                    isSearching = false;
                    searchController.clear();
                  }
                });
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),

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

                child: Icon(
                  isSearching ? Icons.close_rounded : Icons.search_rounded,

                  color: Colors.black87,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),

      /// 🔹 BODY
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// 👋 HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Manage Your Bills",

                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Track upcoming payments and reminders easily.",

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          /// 🎯 FILTERS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),

            child: SizedBox(
              height: 50,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: filters.length,

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),

                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedFilter = index;
                        });
                      },

                      child: _filterChip(
                        label: filters[index],

                        active: selectedFilter == index,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 26),

          /// 📋 BILL LIST
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.symmetric(horizontal: 18),

              children: [
                _billCard(
                  context,
                  icon: Icons.movie_rounded,
                  iconColor: Colors.red,
                  title: "Netflix Subscription",
                  category: "Entertainment",
                  due: "Due in 2 days",
                  amount: "₹499",
                ),

                _billCard(
                  context,
                  icon: Icons.health_and_safety_rounded,
                  iconColor: primaryColor,
                  title: "Health Insurance",
                  category: "Insurance",
                  due: "Due in 5 days",
                  amount: "₹1,200",
                ),

                _billCard(
                  context,
                  icon: Icons.web_rounded,
                  iconColor: primaryColor,
                  title: "Hosting Renewal",
                  category: "Business",
                  due: "Due in 7 days",
                  amount: "₹899",
                ),

                _billCard(
                  context,
                  icon: Icons.music_note_rounded,
                  iconColor: Colors.green,
                  title: "Spotify Premium",
                  category: "Entertainment",
                  due: "Due in 12 days",
                  amount: "₹179",
                ),

                _billCard(
                  context,
                  icon: Icons.lightbulb_rounded,
                  iconColor: Colors.orange,
                  title: "Electricity Bill",
                  category: "Utilities",
                  due: "Due Tomorrow",
                  amount: "₹2,450",
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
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

          child: const Icon(Icons.add_rounded, size: 32, color: Colors.white),

          onPressed: () {},
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
    );
  }

  /// 🔹 FILTER CHIP
  Widget _filterChip({required String label, bool active = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),

      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),

      decoration: BoxDecoration(
        color: active ? primaryColor : Colors.white,

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: active
                ? primaryColor.withOpacity(0.25)
                : Colors.black.withOpacity(0.04),

            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Text(
        label,

        style: TextStyle(
          color: active ? Colors.white : Colors.black87,

          fontWeight: FontWeight.w600,
          fontSize: 13.5,
        ),
      ),
    );
  }

  /// 🔹 BILL CARD
  Widget _billCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String category,
    required String due,
    required String amount,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (_) => BillDetailsScreen(
              title: title,
              type: category,
              amount: amount,
              frequency: "Monthly",
              dueDate: "10 May 2024",
              reminder: "1 day before",
              notes: "",
            ),
          ),
        );
      },

      child: Container(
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

                  const SizedBox(height: 7),

                  Text(
                    category,

                    style: TextStyle(
                      color: greyText,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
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

                    child: Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: Colors.orange.shade700,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          due,

                          style: TextStyle(
                            color: Colors.orange.shade700,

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

            /// 💰 RIGHT SIDE
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,

              children: [
                Text(
                  amount,

                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 19,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 14),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.14),

                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Text(
                    "Pending",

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
      ),
    );
  }
}
