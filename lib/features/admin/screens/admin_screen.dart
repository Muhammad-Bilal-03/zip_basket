import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Admin Panel"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _adminCard("Manage Products", Icons.inventory_2_outlined),
            _adminCard("Manage Categories", Icons.category_outlined),
            _adminCard("Orders & Delivery", Icons.local_shipping_outlined),
            _adminCard("Users", Icons.people_outline),
          ],
        ),
      ),
    );
  }

  Widget _adminCard(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary.withOpacity(0.15),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}