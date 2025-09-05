import 'package:flutter/material.dart';

class MartyrDetailPage extends StatelessWidget {
  final String name;
  final String imagePath;
  final String description;

  const MartyrDetailPage({
    super.key,
    required this.name,
    required this.imagePath,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // صورة الشهيد
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(imagePath, fit: BoxFit.cover, height: 250),
            ),
            const SizedBox(height: 20),

            // اسم الشهيد
            Text(
              name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            // وصف الشهيد
            Text(
              description,
              style: const TextStyle(fontSize: 18, height: 1.5),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
