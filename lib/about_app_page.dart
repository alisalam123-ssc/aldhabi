import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("حول التطبيق"),
        centerTitle: true,
        backgroundColor: Colors.green.shade800,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/islamic_pattern.png"), // ← ضع صورتك هنا
            fit: BoxFit.cover,
            opacity: 0.15, // شفافية خفيفة حتى ما تزعج العين
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            color: Colors.white.withOpacity(0.9), // شفافية بسيطة
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.menu_book_rounded,
                    color: Colors.green.shade800,
                    size: 80,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "سير المنتجبين",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "تطبيق سير المنتجبين هو نافذة توثق تاريخ وقصص الشهداء الأبرار، "
                        "الذين قدّموا أرواحهم في سبيل الدين والوطن. "
                        "يهدف التطبيق إلى حفظ سيرهم العطرة وتخليد مواقفهم البطولية للأجيال القادمة، "
                        "ليكون مرجعاً روحياً وتاريخياً يعكس معاني التضحية والإيثار.\n\n"
                        "تم تنفيذ هذا العمل بعناية وجهد من قبل قسم البرمجة، "
                        "إيماناً بأهمية توظيف التقنية في خدمة الرسالة الإنسانية والإيمانية، "
                        "وجعل سير الشهداء في متناول الجميع.",
                    style: TextStyle(
                      fontSize: 20,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text(
                      "رجوع",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
