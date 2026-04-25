import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingTile("Dark Mode", Icons.dark_mode, trailing: Switch(value: true, onChanged: (v) {}, activeColor: const Color(0xFFFF4B2B))),
          _buildSettingTile("Language", Icons.language, trailing: const Text("English", style: TextStyle(color: Colors.grey))),
          _buildSettingTile("Help Center", Icons.help_outline),
          _buildSettingTile("About App", Icons.info_outline),
        ],
      ),
    );
  }

  Widget _buildSettingTile(String title, IconData icon, {Widget? trailing}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }
}