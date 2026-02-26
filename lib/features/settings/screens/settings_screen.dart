import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SOS Settings
                _buildSectionTitle('SOS Settings'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildSwitchTile(
                    icon: Icons.vibration,
                    title: 'Shake to SOS',
                    subtitle: 'Shake your phone to trigger SOS',
                    value: settingsProvider.shakeToSos,
                    onChanged: (value) => settingsProvider.setShakeToSos(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.power_settings_new,
                    title: 'Power Button SOS',
                    subtitle: 'Triple press power button to trigger SOS',
                    value: settingsProvider.powerButtonSos,
                    onChanged: (value) =>
                        settingsProvider.setPowerButtonSos(value),
                  ),
                  const Divider(height: 1),
                  _buildSliderTile(
                    icon: Icons.timer,
                    title: 'SOS Countdown',
                    subtitle: '${settingsProvider.sosCountdown} seconds',
                    value: settingsProvider.sosCountdown.toDouble(),
                    min: 1,
                    max: 10,
                    onChanged: (value) =>
                        settingsProvider.setSosCountdown(value.toInt()),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.mic,
                    title: 'Auto Record Audio',
                    subtitle: 'Automatically start audio recording during SOS',
                    value: settingsProvider.autoRecordAudio,
                    onChanged: (value) =>
                        settingsProvider.setAutoRecordAudio(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.camera_alt,
                    title: 'Auto Capture Photo',
                    subtitle: 'Automatically capture photos during SOS',
                    value: settingsProvider.autoCapturePhoto,
                    onChanged: (value) =>
                        settingsProvider.setAutoCapturePhoto(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.location_on,
                    title: 'Send Live Location',
                    subtitle: 'Share location with contacts during SOS',
                    value: settingsProvider.sendLiveLocation,
                    onChanged: (value) =>
                        settingsProvider.setSendLiveLocation(value),
                  ),
                ]),
                const SizedBox(height: 24),

                // Privacy Settings
                _buildSectionTitle('Privacy Settings'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildSwitchTile(
                    icon: Icons.location_on,
                    title: 'Share Location',
                    subtitle: 'Allow contacts to view your location',
                    value: settingsProvider.shareLocation,
                    onChanged: (value) =>
                        settingsProvider.setShareLocation(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.visibility_off,
                    title: 'Anonymous Reporting',
                    subtitle: 'Report incidents anonymously',
                    value: settingsProvider.anonymousReporting,
                    onChanged: (value) =>
                        settingsProvider.setAnonymousReporting(value),
                  ),
                ]),
                const SizedBox(height: 24),

                // Notification Settings
                _buildSectionTitle('Notifications'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildSwitchTile(
                    icon: Icons.notifications,
                    title: 'Push Notifications',
                    subtitle: 'Receive push notifications',
                    value: settingsProvider.pushNotifications,
                    onChanged: (value) =>
                        settingsProvider.setPushNotifications(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.sms,
                    title: 'SMS Alerts',
                    subtitle: 'Receive alerts via SMS',
                    value: settingsProvider.smsAlerts,
                    onChanged: (value) => settingsProvider.setSmsAlerts(value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.email,
                    title: 'Email Alerts',
                    subtitle: 'Receive alerts via email',
                    value: settingsProvider.emailAlerts,
                    onChanged: (value) =>
                        settingsProvider.setEmailAlerts(value),
                  ),
                ]),
                const SizedBox(height: 24),

                // Display Settings
                _buildSectionTitle('Display'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildSwitchTile(
                    icon: Icons.dark_mode,
                    title: 'Dark Mode',
                    subtitle: 'Use dark theme',
                    value: settingsProvider.isDarkMode,
                    onChanged: (value) => settingsProvider.setDarkMode(value),
                  ),
                  const Divider(height: 1),
                  _buildLanguageTile(context, settingsProvider),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    icon: Icons.text_fields,
                    title: 'Large Buttons',
                    subtitle: 'Increase button size for easier access',
                    value: settingsProvider.largeButtons,
                    onChanged: (value) =>
                        settingsProvider.setLargeButtons(value),
                  ),
                ]),
                const SizedBox(height: 24),

                // Battery Settings
                _buildSectionTitle('Battery'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildSwitchTile(
                    icon: Icons.battery_saver,
                    title: 'Battery Saver Mode',
                    subtitle: 'Reduce location update frequency',
                    value: settingsProvider.batterySaverMode,
                    onChanged: (value) =>
                        settingsProvider.setBatterySaverMode(value),
                  ),
                  const Divider(height: 1),
                  _buildSliderTile(
                    icon: Icons.gps_fixed,
                    title: 'Location Update Interval',
                    subtitle:
                        '${settingsProvider.locationUpdateInterval} seconds',
                    value: settingsProvider.locationUpdateInterval.toDouble(),
                    min: 10,
                    max: 120,
                    onChanged: (value) => settingsProvider
                        .setLocationUpdateInterval(value.toInt()),
                  ),
                ]),
                const SizedBox(height: 24),

                // Data Management
                _buildSectionTitle('Data Management'),
                const SizedBox(height: 12),
                _buildSettingsCard([
                  _buildMenuTile(
                    icon: Icons.download,
                    title: 'Export Data',
                    subtitle: 'Download your data',
                    onTap: () {
                      // Export data
                    },
                  ),
                  const Divider(height: 1),
                  _buildMenuTile(
                    icon: Icons.delete_forever,
                    title: 'Delete Account',
                    subtitle: 'Permanently delete your account',
                    onTap: () {
                      _showDeleteAccountDialog(context);
                    },
                    isDestructive: true,
                  ),
                ]),
                const SizedBox(height: 24),

                // Reset Settings
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      _showResetDialog(context, settingsProvider);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Reset to Defaults'),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(child: Column(children: children));
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFFF3B30).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFFFF3B30), size: 20),
      ),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: const Color(0xFFFF3B30),
      ),
    );
  }

  Widget _buildSliderTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFFF3B30).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFFFF3B30), size: 20),
      ),
      title: Text(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subtitle, style: const TextStyle(fontSize: 12)),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: (max - min).toInt(),
            onChanged: onChanged,
            activeColor: const Color(0xFFFF3B30),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withValues(alpha: 0.1)
              : const Color(0xFFFF3B30).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : const Color(0xFFFF3B30),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(color: isDestructive ? Colors.red : null),
      ),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildLanguageTile(
    BuildContext context,
    SettingsProvider settingsProvider,
  ) {
    final languages = {
      'en': 'English',
      'hi': 'Hindi',
      'es': 'Spanish',
      'fr': 'French',
    };

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFFF3B30).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.language, color: Color(0xFFFF3B30), size: 20),
      ),
      title: const Text('Language'),
      subtitle: Text(
        languages[settingsProvider.language] ?? 'English',
        style: const TextStyle(fontSize: 12),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Select Language'),
            content: RadioGroup<String>(
              groupValue: settingsProvider.language,
              onChanged: (value) {
                if (value != null) {
                  settingsProvider.setLanguage(value);
                  Navigator.pop(context);
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: languages.entries.map((entry) {
                  return RadioListTile<String>(
                    title: Text(entry.value),
                    value: entry.key,
                    // group value is now provided by the ancestor, so we omit it
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showResetDialog(
    BuildContext context,
    SettingsProvider settingsProvider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text(
          'Are you sure you want to reset all settings to default?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              settingsProvider.resetToDefaults();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to defaults')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Delete account
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
