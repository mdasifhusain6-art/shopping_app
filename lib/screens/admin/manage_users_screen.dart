import 'package:flutter/material.dart';

/// Manage Users Screen
/// Mock user list with Ban/Block and Make Admin popup actions.
class ManageUsersScreen extends StatefulWidget {
  const ManageUsersScreen({super.key});

  @override
  State<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends State<ManageUsersScreen> {
  // Mock users — replace with a real UsersProvider when backend is ready
  final List<Map<String, dynamic>> _users = List.generate(12, (i) => {
    'id': 'u$i',
    'name': ['Aarav Shah', 'Priya Mehta', 'Rahul Verma', 'Sneha Joshi', 'Karan Kapoor',
              'Anita Singh', 'Dev Patel', 'Riya Nair', 'Arjun Roy', 'Meera Kumar',
              'Sanjay Das', 'Pooja Gupta'][i],
    'email': 'user${i + 1}@shoplux.com',
    'role': i == 0 ? 'admin' : 'user',
    'isBanned': false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        title: Text('Manage Users (${_users.length})'),
        backgroundColor: const Color(0xFF1A1F29),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          final isAdmin = user['role'] == 'admin';
          final isBanned = user['isBanned'] as bool;

          return Card(
            color: isBanned ? Colors.red.withOpacity(0.08) : const Color(0xFF1A1F29),
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: isBanned
                  ? const BorderSide(color: Colors.redAccent, width: 1)
                  : BorderSide.none,
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              leading: CircleAvatar(
                backgroundColor: isAdmin ? Colors.deepPurple : Colors.white12,
                child: Text(
                  (user['name'] as String).substring(0, 1).toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              title: Row(
                children: [
                  Text(
                    user['name'] as String,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  if (isAdmin) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text('Admin', style: TextStyle(color: Colors.deepPurpleAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                  if (isBanned) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text('Banned', style: TextStyle(color: Colors.redAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ],
              ),
              subtitle: Text(
                user['email'] as String,
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
              trailing: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: Colors.white38),
                color: const Color(0xFF1A1F29),
                onSelected: (value) {
                  setState(() {
                    if (value == 'admin') {
                      _users[index]['role'] = isAdmin ? 'user' : 'admin';
                    } else if (value == 'ban') {
                      _users[index]['isBanned'] = !isBanned;
                    }
                  });
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(value == 'admin'
                        ? (isAdmin ? '${user['name']} is now a regular user.' : '${user['name']} is now an Admin.')
                        : (isBanned ? '${user['name']} has been unbanned.' : '${user['name']} has been banned.')),
                    backgroundColor: const Color(0xFF1A1F29),
                    behavior: SnackBarBehavior.floating,
                  ));
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'admin',
                    child: Text(
                      isAdmin ? 'Remove Admin Role' : 'Make Admin',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'ban',
                    child: Text(
                      isBanned ? 'Unban User' : 'Ban/Block User',
                      style: TextStyle(color: isBanned ? Colors.greenAccent : Colors.redAccent),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
