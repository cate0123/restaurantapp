import 'package:flutter/material.dart';
import '../screens/profile_page.dart';
import '../screens/notification_page.dart';
import '../screens/cart_page.dart';

class SettingsPage  extends StatelessWidget{

  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.account_circle),
              title: const Text('Profile') ,            
               onTap: () {
                Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage(name: '', email: '', phoneNumber: '', lastName: '',)),
        );
                // Navigate to Profile Page
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              onTap: () {
                // Navigate to Notifications Page
                Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NotificationPage()),
        );
              },
            ),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text('Privacy and Security'),
              onTap: () {
                // Navigate to Privacy and Security Page
              },
            ),
          ],
        ),
      ),
    );
  }
}