import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF607D8B),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            ListTile(
              leading: const CircleAvatar(
                radius: 35,
                backgroundColor: Colors.blueGrey,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              title: const Text('Rubaiya Haque', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: const Text('CSE · 53rd Batch'),
              trailing: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, foregroundColor: Colors.white),
                child: const Text('Edit Profile →'),
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionHeader('ACCOUNT'),
            _buildSettingsCard([
              _buildListTile(Icons.account_circle_outlined, 'My Profile', 'View & edit your info', Colors.blue.shade100, Colors.blue),
              const Divider(height: 1),
              _buildListTile(Icons.remove_red_eye_outlined, 'Privacy', 'Manage permissions', Colors.red.shade100, Colors.red),
              const Divider(height: 1),
              _buildListTile(Icons.security, 'Security', 'Password & 2FA', Colors.green.shade100, Colors.green),
            ]),
            _buildSectionHeader('PREFERENCES'),
            _buildSettingsCard([
              _buildListTile(Icons.nightlight_round, 'Dark Mode', '', Colors.purple.shade100, Colors.purple),
              const Divider(height: 1),
              _buildListTile(Icons.notifications_none, 'Notifications', '', Colors.orange.shade100, Colors.orange),
              const Divider(height: 1),
              _buildListTile(Icons.language, 'Language', 'Bangla', Colors.teal.shade100, Colors.teal),
            ]),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC62828),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle, Color bgColor, Color iconColor) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle.isEmpty ? null : Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }
}