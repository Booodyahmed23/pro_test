import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF1D1D23),
              child: Icon(Icons.person, size: 80, color: Color(0xFFFF4B2B)),
            ),
            const SizedBox(height: 15),
            const Text("Elite Student", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("cs_student@university.edu", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem("Tasks", "12"),
                _buildStatItem("Completed", "8"),
                _buildStatItem("Level", "2"),
              ],
            ),
            const SizedBox(height: 40),

            // Action Buttons
            _buildProfileOption(Icons.edit, "Edit Profile"),
            _buildProfileOption(Icons.security, "Security Settings"),
            _buildProfileOption(Icons.logout, "Logout", isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Color(0xFFFF4B2B), fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildProfileOption(IconData icon, String title, {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.red : Colors.white70),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.red : Colors.white)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}