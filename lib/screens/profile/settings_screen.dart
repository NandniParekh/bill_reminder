import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  /// COLORS
  static const Color primaryColor = Color(0xFFAD9369);

  /// SECURITY
  bool isAppLockEnabled = false;

  bool isFingerprintEnabled = false;

  /// CURRENCY
  String selectedCurrency = "INR (₹)";

  /// PROFILE CONTROLLERS
  final TextEditingController nameController = TextEditingController(
    text: "Jaimin Parmar",
  );

  final TextEditingController emailController = TextEditingController(
    text: "jaimin@gmail.com",
  );

  final TextEditingController phoneController = TextEditingController(
    text: "+91 9876543210",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      /// APP BAR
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

        title: const Text(
          "Settings",

          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),
      ),

      /// BODY
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// PROFILE HEADER
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,

                  colors: [primaryColor, primaryColor.withOpacity(0.92)],
                ),

                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.28),

                    blurRadius: 18,

                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [
                  /// AVATAR
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.white.withOpacity(0.7),

                            width: 2,
                          ),
                        ),

                        child: const CircleAvatar(
                          radius: 34,

                          backgroundColor: Colors.white,

                          child: Icon(
                            Icons.person_rounded,

                            size: 38,

                            color: primaryColor,
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        right: 0,

                        child: Container(
                          padding: const EdgeInsets.all(6),

                          decoration: const BoxDecoration(
                            color: Colors.white,

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.edit_rounded,

                            size: 14,

                            color: primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 18),

                  /// USER INFO
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          nameController.text,

                          style: const TextStyle(
                            color: Colors.white,

                            fontSize: 22,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          emailController.text,

                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),

                            fontSize: 14.5,
                          ),
                        ),

                        const SizedBox(height: 12),

                        InkWell(
                          onTap: () {
                            _showEditProfileDialog();
                          },

                          borderRadius: BorderRadius.circular(14),

                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),

                              borderRadius: BorderRadius.circular(14),
                            ),

                            child: const Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                Icon(
                                  Icons.edit_outlined,

                                  color: Colors.white,

                                  size: 16,
                                ),

                                SizedBox(width: 8),

                                Text(
                                  "Edit Profile",

                                  style: TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ACCOUNT
            _sectionTitle("Account"),

            const SizedBox(height: 16),

            _settingTile(
              icon: Icons.person_outline_rounded,

              title: "Personal Information",

              subtitle: "Manage your profile details",

              onTap: () {
                _showEditProfileDialog();
              },
            ),

            _settingTile(
              icon: Icons.email_outlined,

              title: "Email Address",

              subtitle: emailController.text,

              onTap: () {
                _showEditProfileDialog();
              },
            ),

            _settingTile(
              icon: Icons.phone_outlined,

              title: "Phone Number",

              subtitle: phoneController.text,

              onTap: () {
                _showEditProfileDialog();
              },
            ),

            const SizedBox(height: 28),

            /// APP PREFERENCES
            _sectionTitle("App Preferences"),

            const SizedBox(height: 16),

            _dropdownTile(
              icon: Icons.currency_rupee_rounded,

              title: "Currency",

              value: selectedCurrency,

              items: ["INR (₹)", "USD (\$)", "EUR (€)"],

              onChanged: (value) {
                setState(() {
                  selectedCurrency = value!;
                });
              },
            ),

            const SizedBox(height: 28),

            /// SECURITY
            _sectionTitle("Security"),

            const SizedBox(height: 16),

            _switchTile(
              icon: Icons.lock_outline_rounded,

              title: "App Lock",

              subtitle: "Secure app with device lock",

              value: isAppLockEnabled,

              onChanged: (value) {
                setState(() {
                  isAppLockEnabled = value;
                });
              },
            ),

            _switchTile(
              icon: Icons.fingerprint_rounded,

              title: "Fingerprint Lock",

              subtitle: "Unlock app using fingerprint",

              value: isFingerprintEnabled,

              onChanged: (value) {
                setState(() {
                  isFingerprintEnabled = value;
                });
              },
            ),

            _settingTile(
              icon: Icons.password_rounded,

              title: "Change Password",

              subtitle: "Update your account password",

              onTap: () {},
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),

      child: Text(
        title,

        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  /// NORMAL TILE
  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),

            blurRadius: 14,

            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(24),

          onTap: onTap,

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),

            child: Row(
              children: [
                /// ICON
                Container(
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.12),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Icon(icon, color: primaryColor, size: 24),
                ),

                const SizedBox(width: 18),

                /// TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        title,

                        style: const TextStyle(
                          fontWeight: FontWeight.w700,

                          fontSize: 15.5,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        subtitle,

                        style: TextStyle(
                          color: Colors.grey.shade600,

                          fontSize: 13.8,

                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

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

  /// SWITCH TILE
  Widget _switchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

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
          /// ICON
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: primaryColor, size: 24),
          ),

          const SizedBox(width: 18),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    fontWeight: FontWeight.w700,

                    fontSize: 15.5,

                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,

                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13.8),
                ),
              ],
            ),
          ),

          /// SWITCH
          Switch(value: value, activeColor: primaryColor, onChanged: onChanged),
        ],
      ),
    );
  }

  /// DROPDOWN TILE
  Widget _dropdownTile({
    required IconData icon,
    required String title,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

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
          /// ICON
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: primaryColor, size: 24),
          ),

          const SizedBox(width: 18),

          /// TITLE
          Expanded(
            child: const Text(
              "Currency",

              style: TextStyle(
                fontWeight: FontWeight.w700,

                fontSize: 15.5,

                color: Colors.black87,
              ),
            ),
          ),

          /// DROPDOWN
          DropdownButton<String>(
            value: value,

            underline: const SizedBox(),

            borderRadius: BorderRadius.circular(18),

            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),

            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  /// EDIT PROFILE DIALOG
  void _showEditProfileDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),

          title: const Text(
            "Edit Profile",

            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                _dialogField(
                  controller: nameController,

                  label: "Name",

                  icon: Icons.person_outline_rounded,
                ),

                const SizedBox(height: 18),

                _dialogField(
                  controller: emailController,

                  label: "Email",

                  icon: Icons.email_outlined,
                ),

                const SizedBox(height: 18),

                _dialogField(
                  controller: phoneController,

                  label: "Phone Number",

                  icon: Icons.phone_outlined,
                ),
              ],
            ),
          ),

          actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text(
                "Cancel",

                style: TextStyle(
                  color: Colors.grey.shade700,

                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,

                elevation: 0,

                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              onPressed: () {
                setState(() {});

                Navigator.pop(context);
              },

              child: const Text(
                "Save",

                style: TextStyle(
                  color: Colors.white,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// DIALOG FIELD
  Widget _dialogField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,

      decoration: InputDecoration(
        labelText: label,

        filled: true,

        fillColor: const Color(0xFFF9F9F9),

        prefixIcon: Icon(icon, color: primaryColor),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide(color: Colors.grey.shade200),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: const BorderSide(color: primaryColor, width: 1.5),
        ),
      ),
    );
  }
}
