
import 'package:app_lanchonet/screens/main_wrapper.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isHome;

  const CustomAppBar({super.key, required this.title, this.isHome = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (!isHome) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const MainWrapper(initialIndex: 0)),
                  (Route<dynamic> route) => false,
                );
              }
            },
            child: Image.asset(
              'assets/icon.png',
              height: 40,
            ),
          ),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
