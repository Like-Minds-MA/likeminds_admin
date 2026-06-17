import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/settings_model.dart';
import 'package:likeminds_admin/widgets/settings_widgets/setting_section.dart';
import 'package:likeminds_admin/widgets/settings_widgets/settings_dropdown.dart';
import 'package:likeminds_admin/widgets/settings_widgets/settings_toggle.dart';
import 'package:likeminds_admin/widgets/settings_widgets/settings_model.dart';

class EnhancedSettingsScreen extends StatefulWidget {
  const EnhancedSettingsScreen({super.key});

  @override
  State<EnhancedSettingsScreen> createState() => _EnhancedSettingsScreenState();
}

class _EnhancedSettingsScreenState extends State<EnhancedSettingsScreen> {
  AdminSettingModel? _settings;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final data = await ApiClient.fetchAdminSettings();
    setState(() {
      _settings = data;
      _isLoading = false;
    });
  }

  // Future<void> _loadSettings() async {
  //   try {
  //     final data = await ApiClient.fetchAdminSettings();

  //     print("SETTINGS RESPONSE: $data");

  //     setState(() {
  //       _settings = data;
  //       _isLoading = false;
  //     });
  //   } catch (e) {
  //     print("SETTINGS ERROR: $e");

  //     setState(() {
  //       _isLoading = false;
  //     });
  //   }
  // }

  void _updateSettings(AdminSettingModel newSettings) {
    setState(() {
      _settings = newSettings;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    print(_settings);

    if (_settings == null) {
      return const Scaffold(
        body: Center(child: Text("Failed to load settings.")),
      );
    }

    final s = _settings!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preferences
            SettingsSection(
              category: SettingsCategory.preferences,
              child: Column(
                children: [
                  SettingsDropdown(
                    title: 'Appearance',
                    description: 'Light or dark mode',
                    value: s.appearance,
                    items: const ['light', 'dark', 'system'],
                    onChanged: (value) =>
                        _updateSettings(s.copyWith(appearance: value)),
                  ),
                  const Divider(),
                  SettingsDropdown(
                    title: 'Language',
                    description: 'Preferred language',
                    value: s.language,
                    // Enum: en, es, fr, de
                    items: const ['en', 'es', 'fr', 'de'],
                    onChanged: (value) =>
                        _updateSettings(s.copyWith(language: value)),
                  ),
                ],
              ),
            ),

            // Notifications
            SettingsSection(
              category: SettingsCategory.notifications,
              child: Column(
                children: [
                  SettingsToggle(
                    title: 'Email Notifications',
                    description: 'Receive email updates',
                    value: s.emailNotificationsEnabled,
                    onChanged: (value) => _updateSettings(
                      s.copyWith(emailNotificationsEnabled: value),
                    ),
                  ),
                  const Divider(),
                  SettingsToggle(
                    title: 'Push Notifications',
                    description: 'Receive push alerts',
                    value: s.pushNotificationsEnabled,
                    onChanged: (value) => _updateSettings(
                      s.copyWith(pushNotificationsEnabled: value),
                    ),
                  ),
                ],
              ),
            ),

            // Security
            SettingsSection(
              category: SettingsCategory.security,
              child: SettingsToggle(
                title: 'Two-Factor Authentication',
                description: 'Extra security layer',
                value: s.twoFactorAuthEnabled,
                onChanged: (value) =>
                    _updateSettings(s.copyWith(twoFactorAuthEnabled: value)),
              ),
            ),

            const SizedBox(height: 24),

            // Dates (read-only)
            Text(
              "Created At: ${formatDate(s.createdAt)}",
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              "Updated At: ${formatDate(s.updatedAt)}",
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 32),

            // Save Button
            ElevatedButton(
              // onPressed: () async {
              //   if (_settings == null) return;

              //   try {
              //     await ApiClient.updateAdminSettings(_settings!);

              //     ScaffoldMessenger.of(context).showSnackBar(
              //       const SnackBar(
              //         content: Text('Settings saved successfully!'),
              //         backgroundColor: Colors.green,
              //       ),
              //     );
              //   } catch (e) {
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       const SnackBar(
              //         content: Text('Failed to save settings'),
              //         backgroundColor: Colors.red,
              //       ),
              //     );
              //   }
              // },
              onPressed: _isLoading
                  ? null
                  : () async {
                      if (_settings == null) return;

                      setState(() => _isLoading = true);

                      try {
                        // 1. Send update
                        await ApiClient.updateAdminSettings(_settings!);

                        // 2. Re-fetch from backend (IMPORTANT PART)
                        await _loadSettings();

                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Settings updated successfully'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      } catch (e) {
                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Failed to update settings'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } finally {
                        if (mounted) {
                          setState(() => _isLoading = false);
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A148C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
