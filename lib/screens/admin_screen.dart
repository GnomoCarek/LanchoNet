
import 'package:app_lanchonet/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Admin'),
      body: Center(
        child: Text('Welcome, Admin!'),
      ),
    );
  }
}
