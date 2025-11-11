import 'package:flutter/material.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage Users',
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
                leading: const Icon(Icons.search, color: Color(0xFFDC2626)),
                title: const Text('Search Users', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Find and manage user accounts', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to search users screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.block, color: Color(0xFFEF4444)),
                title: const Text('Suspended Users', style: TextStyle(color: Colors.white)),
                subtitle: const Text('View and manage suspended accounts', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to suspended users screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.warning, color: Color(0xFFF59E0B)),
                title: const Text('Reported Users', style: TextStyle(color: Colors.white)),
                subtitle: const Text('View users reported by community', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to reported users screen
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E293B),
              child: ListTile(
                leading: const Icon(Icons.person_add, color: Color(0xFF10B981)),
                title: const Text('Add Admin', style: TextStyle(color: Colors.white)),
                subtitle: const Text('Grant admin access to a user', style: TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  // Navigate to add admin screen
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}