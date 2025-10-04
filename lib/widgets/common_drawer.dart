import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 35,
                    color: Color(0xFF006A6B),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Blue Carbon MRV',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'User Account',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text('Map View'),
            onTap: () {
              Navigator.pop(context);
              _showComingSoon(context, 'Map View');
            },
          ),
          ListTile(
            leading: const Icon(Icons.library_books),
            title: const Text('Knowledge Hub'),
            onTap: () {
              Navigator.pop(context);
              _showComingSoon(context, 'Knowledge Hub');
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              _showComingSoon(context, 'Profile');
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Help / FAQs'),
            onTap: () {
              Navigator.pop(context);
              _showComingSoon(context, 'Help / FAQs');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              context.read<AppStateProvider>().logout();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }
}
