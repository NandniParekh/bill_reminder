import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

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
          "Help Center",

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
            /// 🔍 SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),

              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search for help...",

                  hintStyle: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 15,
                  ),

                  icon: const Icon(Icons.search_rounded, color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// 📋 FAQ LIST
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),

                children: [
                  _faqTile(
                    question: "How do I add a new reminder?",

                    answer:
                        "Tap on the + button on the home screen and fill reminder details like title, date, category and save.",
                  ),

                  _faqTile(
                    question: "How do renewal alerts work?",

                    answer:
                        "The app automatically sends notification alerts before the renewal date.",
                  ),

                  _faqTile(
                    question: "How can I add a client or service?",

                    answer:
                        "Go to reminders section and tap add button to create a new client or service reminder.",
                  ),

                  _faqTile(
                    question: "How can I backup my data?",

                    answer:
                        "Use Backup & Sync option available in profile settings.",
                  ),

                  _faqTile(
                    question: "How do I restore my data?",

                    answer:
                        "Login using the same account and enable sync to restore your data.",
                  ),

                  _faqTile(
                    question: "How do I delete a reminder?",

                    answer:
                        "Open reminder details and tap delete button from options menu.",
                  ),

                  const SizedBox(height: 28),

                  /// 🎧 CONTACT SUPPORT CARD
                  Container(
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.12),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                              ),

                              child: const Icon(
                                Icons.headset_mic_rounded,
                                color: primaryColor,
                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 16),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    "Can't find your answer?",

                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 6),

                                  Text(
                                    "Our support team is always ready to help you.",

                                    style: TextStyle(
                                      color: Colors.grey,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        /// 🚀 SUPPORT BUTTON
                        Material(
                          borderRadius: BorderRadius.circular(20),

                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),

                            onTap: () {},

                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 18),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),

                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,

                                  colors: [primaryColor, secondaryColor],
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: primaryColor.withOpacity(0.3),

                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),

                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                                  Icon(
                                    Icons.support_agent_rounded,
                                    color: Colors.white,
                                  ),

                                  SizedBox(width: 10),

                                  Text(
                                    "Contact Support",

                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 FAQ TILE
  Widget _faqTile({required String question, required String answer}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Theme(
        data: ThemeData().copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),

          childrenPadding: const EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: 20,
          ),

          iconColor: primaryColor,
          collapsedIconColor: Colors.grey.shade500,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),

          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),

          title: Text(
            question,

            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
              height: 1.4,
            ),
          ),

          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFFF9F9F9),
                borderRadius: BorderRadius.circular(16),
              ),

              child: Text(
                answer,

                style: TextStyle(
                  color: Colors.grey,
                  height: 1.6,
                  fontSize: 14.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
