import 'package:flutter/material.dart';
import 'package:project/homepages/aicompanion.dart';
import 'package:project/homepages/navagationmode.dart';
import 'package:project/homepages/objectdetection.dart';
import 'package:project/homepages/signlanguagetranslator.dart';
import 'package:project/homepages/textreader.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. الخلفية الثابتة
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // 2. الهيدر (اللوجو والترحيب)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      const Hero(
                        tag: 'logo',
                        child: CircleAvatar(
                          radius: 22,
                          backgroundImage: AssetImage(
                            'assets/images/logo.jpeg',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Welcome Back",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Choose a mode to get started",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.circle, color: Colors.green, size: 10),
                    ],
                  ),
                ),

                // 3. المحتوى مع شريط التمرير (Scrollbar) كما يظهر في الصورة
                Expanded(
                  child: RawScrollbar(
                    thumbColor: Colors.white.withOpacity(0.5),
                    radius: const Radius.circular(20),
                    thickness: 5,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionTitle("PRIMARY MODES"),
                          const SizedBox(height: 12),

                          _buildModeCard(
                            icon: Icons.near_me_outlined,
                            title: "Navigation Mode",
                            iconColor: Colors.blueAccent,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Navagationmode(),
                                ),
                              );
                            },
                          ),
                          _buildModeCard(
                            icon: Icons.front_hand_outlined,
                            title: "Sign Language Translator",
                            iconColor: Colors.purpleAccent,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const Signlanguagetranslator(),
                                ),
                              );
                            },
                          ),
                          _buildModeCard(
                            icon: Icons.smart_toy_outlined,
                            title: "AI Companion",
                            iconColor: Colors.deepPurpleAccent,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Aicompanion(),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 25),
                          _buildSectionTitle("TOOLS"),
                          const SizedBox(height: 12),

                          // شبكة الأدوات
                          Row(
                            children: [
                              Expanded(
                                child: _buildToolCard(
                                  icon: Icons.center_focus_weak,
                                  title: "Object Detection",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const Objectdetection(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: _buildToolCard(
                                  icon: Icons.insert_drive_file_outlined,
                                  title: "Text Reader",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const Textreader(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          _buildToolCard(
                            icon: Icons.mic_none_rounded,
                            title: "Speech to Text",
                            width: MediaQuery.of(context).size.width * 0.44,
                            onTap: () {},
                          ),

                          const SizedBox(height: 30),
                          _buildVoiceActiveBar(),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- الـ Widgets المساعدة بالتنسيق الدقيق ---

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Icon(Icons.circle, color: Colors.grey.shade400, size: 10),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildModeCard({
    required IconData icon,
    required String title,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22), // الحواف ناعمة زي الصورة
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor, size: 28),
              ),
              const SizedBox(width: 18),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C4A6F),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToolCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    double? width,
  }) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.grey.shade700, size: 26),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVoiceActiveBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE3F2FD),
            child: Icon(Icons.mic, color: Colors.blue, size: 20),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Voice Commands: Active",
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
              ),
              Text(
                "Say \"Hey Sense\" to start",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.bar_chart_rounded, color: Colors.green, size: 24),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80,
      padding: const EdgeInsets.only(bottom: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.history_rounded, "History"),
          _buildNavItem(Icons.person_2_outlined, "Profile"),
          _buildNavItem(Icons.settings_outlined, "Settings"),
          _buildNavItem(Icons.help_outline_rounded, "Help"),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 24),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
