import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  // 🎨 COLORS
  static const Color primaryColor = Color.fromARGB(255, 173, 147, 105);

  static const Color secondaryColor = Color.fromARGB(255, 105, 116, 68);

  static const Color cardColor = Color(0xFFF8F6F2);

  final TextEditingController feedbackController = TextEditingController();

  int selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,

        title: Text(
          "Feedback & Suggestions",

          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// TOP CARD
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: cardColor,

                borderRadius: BorderRadius.circular(24),

                border: Border.all(color: Colors.grey.shade200),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [
                        Text(
                          "We value your feedback!",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Help us improve your app experience.",

                          style: TextStyle(color: Colors.grey, fontSize: 15),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Icon(
                      Icons.feedback_outlined,
                      size: 50,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// RATING TITLE
            Text(
              "Rate Your Experience",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 18),

            /// STAR RATING
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },

                  icon: Icon(
                    Icons.star,

                    size: 38,

                    color: index < selectedRating
                        ? Colors.orange
                        : Colors.grey.shade300,
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            /// FEEDBACK FIELD
            Text(
              "Write Your Feedback",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: feedbackController,

              maxLines: 6,

              decoration: InputDecoration(
                hintText: "Tell us what you liked or what can be improved...",

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: const BorderSide(color: primaryColor),
                ),
              ),
            ),

            const SizedBox(height: 35),

            /// SUBMIT BUTTON
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),

                gradient: const LinearGradient(
                  colors: [primaryColor, secondaryColor],
                ),
              ),

              child: const Center(
                child: Text(
                  "Submit Feedback",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
