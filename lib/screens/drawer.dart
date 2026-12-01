import 'package:flutter/material.dart';
import '../screens/settings_page.dart';
import '../screens/profile_page.dart';
import '../screens/search_page.dart';
import '../screens/notification_page.dart';


class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {'name': 'Pizza', 'icon': Icons.local_pizza},
    {'name': 'Burgers', 'icon': Icons.fastfood},
    {'name': 'Drinks', 'icon': Icons.local_drink},
    {'name': 'Desserts', 'icon': Icons.cake},
    {'name': 'Pasta', 'icon': Icons.ramen_dining},
  ];

   HomePage({super.key});
  @override
  Widget build (BuildContext contex)=> Scaffold(
    appBar: AppBar(
      title: const Text('Home'),
      backgroundColor: Colors.blue,
    ),
    drawer:  NavigationDrawer(),);

  }
  class NavigationDrawer extends StatelessWidget {
const NavigationDrawer({super.key});
@override
Widget build (BuildContext context) => Drawer(
child: SingleChildScrollView(
  child: Column( crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      buildHeader(context),
      buildMenuItems(context),

    ],))
);
Widget buildHeader (BuildContext context) => Container(
  padding: EdgeInsets.only(
    top: MediaQuery.of(context).padding.top ,
    bottom: 20,
  ),
);

Widget buildMenuItems (BuildContext context) => Wrap(
  runSpacing: 8,
  children: <Widget>[
    ListTile(
      leading: const Icon(Icons.home),
      title: const Text('Home'),
      onTap: () {
        Navigator.pop(context); // Close the drawer
      },
    ),
    ListTile(
      leading: const Icon(Icons.search),
      title: const Text('Search'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SearchPage(query: '',)),
        );
      },
    ),
    ListTile(
      leading: const Icon(Icons.notifications),
      title: const Text('Notifications'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NotificationPage()),
        );
      },
    ),
    ListTile(
      leading: const Icon(Icons.settings),
      title: const Text('Settings'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SettingsPage()),
        );
      },
    ),
    ListTile(
      leading: const Icon(Icons.person),
      title: const Text('Profile'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage(name: '', email: '', phoneNumber: '', lastName: '',)),
        );
      },
    ),
  ],
);

  } 

