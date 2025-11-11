import 'package:flutter/material.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security Controls'),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Security Settings',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.shield, color: Color(0xFF8B5CF6)),
                title: const Text('Active Sessions', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Manage logged-in devices', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to active sessions screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.warning, color: Color(0xFFEF4444)),
                title: const Text('Suspicious Activity', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Review flagged events', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to suspicious activity screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.block, color: Color(0xFFEF4444)),
                title: const Text('Banned IPs', style: TextStyle(color: Colors.white)),
                subtitle: const Text('View and manage blocked IPs', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to banned IPs screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: SwitchListTile(
                title: const Text('Auto-Moderation', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Enable AI-based content filtering', style: TextStyle(color: Colors.grey)),
                value: true,
                activeColor: const Color(0xFFDC2626),
                onChanged: (value) {
                  // Toggle auto-moderation
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: SwitchListTile(
                title: const Text('Login Notifications', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Get alerts on new logins', style: TextStyle(color: Colors.grey)),
                value: true,
                activeColor: const Color(0xFFDC2626),
                onChanged: (value) {
                  // Toggle notifications
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}