import 'package:flutter/material.dart';
import 'package:flutter_new/colors.dart';
import 'orders_screen.dart'; // IMPORTANT

class Drawermenu extends StatelessWidget {
  const Drawermenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, primaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.transparent),
              accountName: Text("Your Name"),
              accountEmail: Text("your@email.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500",
                ),
              ),
            ),

            // ✅ ORDERS NAVIGATION
            MenuList(
              title: "Orders",
              iconName: Icons.border_color,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OrdersScreen(),
                  ),
                );
              },
            ),

            MenuList(
              title: "Address",
              iconName: Icons.bookmark,
              onTap: () => Navigator.pop(context),
            ),

            MenuList(
              title: "Notification",
              iconName: Icons.notifications,
              onTap: () => Navigator.pop(context),
            ),

            MenuList(
              title: "Help",
              iconName: Icons.help,
              onTap: () => Navigator.pop(context),
            ),

            MenuList(
              title: "About",
              iconName: Icons.account_box,
              onTap: () => Navigator.pop(context),
            ),

            MenuList(
              title: "Rate us",
              iconName: Icons.star_half,
              onTap: () => Navigator.pop(context),
            ),

            MenuList(
              title: "Log out",
              iconName: Icons.exit_to_app,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuList extends StatelessWidget {
  final String title;
  final IconData iconName;
  final VoidCallback onTap;

  const MenuList({
    super.key,
    required this.title,
    required this.iconName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            splashColor: Colors.white30,
            highlightColor: Colors.white10,
            onTap: onTap,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(iconName, color: Colors.white),
              ),
              title: Text(
                title,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}