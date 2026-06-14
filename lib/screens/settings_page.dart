import 'package:flutter/material.dart';
import '../core/theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  bool _notifications = true;

  // start with the current theme so the switch matches reality
  bool _darkMode =
      AppTheme.themeNotifier.value == ThemeMode.dark;

  bool _emailUpdates = true;

  @override
  Widget build(BuildContext context) {

    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(
          AppTheme.space16,
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // preferences section notifications and  theme, email

            Text(
              "Preferences",
              style: AppTheme.titleMedium,
            ),

            const SizedBox(
              height: AppTheme.space12,
            ),

            Container(
              decoration:
              AppTheme.cardDecoration(context),

              child: Column(
                children: [

                  _buildSwitchOption(
                    icon:
                    Icons.notifications_none_outlined,
                    title: "Push Notifications",
                    subtitle:
                    "Receive order updates",
                    value: _notifications,

                    onChanged: (value) {
                      setState(() {
                        _notifications = value;
                      });
                    },
                  ),

                  _buildDivider(),


                  // toggling this switches the whole app theme via the notifier
                  _buildSwitchOption(
                    icon: Icons.dark_mode_outlined,
                    title: _darkMode
                        ? "Dark Mode"
                        : "Light Mode",

                    subtitle:
                    "Change app appearance",

                    value: _darkMode,

                    onChanged: (value) {

                      setState(() {
                        _darkMode = value;

                        AppTheme.themeNotifier.value =
                        value
                            ? ThemeMode.dark
                            : ThemeMode.light;
                      });
                    },
                  ),

                  _buildDivider(),

                  _buildSwitchOption(
                    icon: Icons.email_outlined,
                    title: "Email Updates",
                    subtitle:
                    "Receive news and offers",
                    value: _emailUpdates,

                    onChanged: (value) {
                      setState(() {
                        _emailUpdates = value;
                      });
                    },
                  ),
                ],
              ),
            ),


            // about section app version and  privacy policy, terms
            const SizedBox(
              height: AppTheme.space24,
            ),



            Text(
              "About",
              style: AppTheme.titleMedium,
            ),

            const SizedBox(
              height: AppTheme.space12,
            ),

            Container(
              decoration:
              AppTheme.cardDecoration(context),

              child: Column(
                children: [

                  _buildVersionTile(),

                  _buildDivider(),

                  _buildInfoOption(
                    icon:
                    Icons.privacy_tip_outlined,

                    title: "Privacy Policy",

                    onTap: () {
                      _showInfoDialog(
                        title:
                        "Privacy Policy",

                        content:
                        "Your personal information is securely protected and never shared with third parties.",
                      );
                    },
                  ),

                  _buildDivider(),

                  _buildInfoOption(
                    icon:
                    Icons.description_outlined,

                    title:
                    "Terms of Service",

                    onTap: () {
                      _showInfoDialog(
                        title:
                        "Terms of Service",

                        content:
                        "By using this application, you agree to our terms and conditions.",
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // reusable row with icon and title/subtitle and switch
  Widget _buildSwitchOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {

    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space8,
      ),

      child: Row(
        children: [

          _buildIconContainer(icon),

          const SizedBox(
            width: AppTheme.space16,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  subtitle,
                  style: AppTheme.bodyLarge,
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,

            activeColor: AppTheme.white,
            activeTrackColor:
            AppTheme.primary,

            inactiveThumbColor:
            AppTheme.white,

            inactiveTrackColor:
            AppTheme.primaryLight,

            trackOutlineColor:
            WidgetStateProperty.all(
              Colors.transparent,
            ),

            trackOutlineWidth:
            WidgetStateProperty.all(0),
          ),
        ],
      ),
    );
  }

  // reusable row with icon and  title and  arrow for privacy policy, terms etc
  Widget _buildInfoOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {

    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color;

    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(16),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space14,
        ),

        child: Row(
          children: [

            _buildIconContainer(icon),

            const SizedBox(
              width: AppTheme.space16,
            ),

            Expanded(
              child: Text(
                title,

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppTheme.lightGrey,
            ),
          ],
        ),
      ),
    );
  }

  // shows the app version just hardcoded for now

  Widget _buildVersionTile() {

    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space14,
      ),

      child: Row(
        children: [

          _buildIconContainer(
            Icons.info_outline,
          ),

          const SizedBox(
            width: AppTheme.space16,
          ),

          Expanded(
            child: Text(
              "App Version",

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),

          Text(
            "1.0.0",
            style: AppTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  // small rounded container used for the leading icon in each row


  Widget _buildIconContainer(
      IconData icon,
      ) {
    return Container(
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color:
        AppTheme.primary.withValues(
          alpha: 0.1,
        ),

        borderRadius:
        BorderRadius.circular(12),
      ),

      child: Icon(
        icon,
        color: AppTheme.primary,
      ),
    );
  }

  // generic popup for privacy policy and  terms of service


  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color:
      Theme.of(context).dividerColor,
    );
  }

  // ───────────── DIALOG ─────────────

  void _showInfoDialog({
    required String title,
    required String content,
  }) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
          Theme.of(context).cardColor,

          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(20),
          ),

          title: Text(
            title,

            style:
            Theme.of(context)
                .textTheme
                .titleLarge,
          ),

          content: Text(
            content,

            style:
            Theme.of(context)
                .textTheme
                .bodyMedium,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "Close",
                style: TextStyle(
                  color: AppTheme.primary,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}