import 'package:flutter/material.dart';

class MartyrDetailPage extends StatelessWidget {
  final String name, imagePath, description;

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
      body: SingleChildScrollView(   // عشان النص يطول عن الشاشة
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // الصورة مستطيلة عريضة
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),

              // النصوص (هنا نخليها طويلة عشان تختبر التمرير)
              Text(
                description , // كرر النص 20 مرة لتجربة نص طويل
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
