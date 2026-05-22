import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool reminderOn = true;
  bool soundOn = true;
  bool vibrationOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        centerTitle: true,
        title: Text(
          "Notification Settings",
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            _switchTile(
              title: "Reminders",
              value: reminderOn,
              onChanged: (val) {
                setState(() => reminderOn = val);
              },
            ),

            _switchTile(
              title: "Sound",
              value: soundOn,
              onChanged: (val) {
                setState(() => soundOn = val);
              },
            ),

            _switchTile(
              title: "Vibration",
              value: vibrationOn,
              onChanged: (val) {
                setState(() => vibrationOn = val);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFFAD9369),

        title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),

        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
