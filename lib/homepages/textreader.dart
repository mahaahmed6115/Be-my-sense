import 'package:flutter/material.dart';

class Textreader extends StatefulWidget {
  const Textreader({super.key});

  @override
  State<Textreader> createState() => _TextreaderState();
}

class _TextreaderState extends State<Textreader> {
  // متغيرات للتحكم في الحالة (State)
  String selectedLanguage = "English";
  double readingSpeed = 1.0; // السرعة الافتراضية

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // 1. الخلفية الثابتة للتطبيق
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // العنوان والوصف
                  const Text(
                    "Text Reader",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "OCR text recognition and text-to-speech",
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),

                  const SizedBox(height: 30),

                  // 2. حاوية الكاميرا (تم تصغير المربع هنا بناءً على طلبك)
                  Container(
                    height:
                        MediaQuery.of(context).size.height *
                        0.22, // تم تصغير الارتفاع ليكون أسمبل
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.description_outlined,
                          color: Colors.grey.shade400,
                          size: 50, // تصغير بسيط للأيقونة للتناسق
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Point camera at text to read",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 3. حاوية الإعدادات (Language & Speed)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // اختيار اللغة
                        Row(
                          children: const [
                            Icon(Icons.translate, size: 18, color: Colors.grey),
                            SizedBox(width: 8),
                            Text(
                              "Language",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF345A81),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _buildLanguageDropdown(),

                        const SizedBox(height: 25), // زيادة المسافة بين العناصر
                        // سرعة القراءة
                        Row(
                          children: const [
                            Icon(
                              Icons.volume_up_outlined,
                              size: 18,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Reading Speed",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF345A81),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        // الـ Slider الانسيابي
                        Slider(
                          value: readingSpeed,
                          min: 0.5,
                          max: 2.0,
                          activeColor: const Color(0xFF345A81),
                          inactiveColor: Colors.grey.shade200,
                          onChanged: (value) {
                            setState(() => readingSpeed = value);
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 4. زر بدء الفحص (Start Scanning)
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text(
                        "Start Scanning",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF345A81),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 5. بطاقة النصائح
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.insert_drive_file_outlined,
                          color: Color(0xFF1976D2),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Text Recognition Tips",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1976D2),
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Ensure good lighting and hold the camera steady. The text should be clear and in focus for best results.",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedLanguage,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: ["English", "Arabic", "French", "Spanish"]
              .map(
                (lang) => DropdownMenuItem(
                  value: lang,
                  child: Text(lang, style: const TextStyle(fontSize: 14)),
                ),
              )
              .toList(),
          onChanged: (val) => setState(() => selectedLanguage = val!),
        ),
      ),
    );
  }
}
