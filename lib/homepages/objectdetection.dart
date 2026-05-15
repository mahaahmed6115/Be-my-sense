import 'package:flutter/material.dart';
import 'package:project/Api/Authservice.dart'; // استيراد السيرفس

class Objectdetection extends StatefulWidget {
  final String? token; // استقبال التوكن لربطه بالـ API
  const Objectdetection({super.key, this.token});

  @override
  State<Objectdetection> createState() => _ObjectdetectionState();
}

class _ObjectdetectionState extends State<Objectdetection> {
  bool isAudioEnabled = true;
  final AuthService _authService = AuthService();
  bool _isScanning = false;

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
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  const Text(
                    "Object Detection",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "AI-powered object recognition and identification",
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    height: MediaQuery.of(context).size.height * 0.32,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.crop_free_rounded,
                          color: Colors.grey.shade400,
                          size: 80,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Point camera at objects to detect",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.volume_up_outlined,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          "Audio Announcements",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF345A81),
                          ),
                        ),
                        const Spacer(),

                        Switch(
                          value: isAudioEnabled,
                          onChanged: (value) {
                            setState(() {
                              isAudioEnabled = value;
                            });
                          },
                          activeColor: const Color(0xFF345A81),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _isScanning
                          ? null
                          : () async {
                              if (widget.token == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please login first to use AI features",
                                    ),
                                  ),
                                );
                                return;
                              }

                              setState(() => _isScanning = true);
                              try {
                                // ملاحظة: هنا بنفترض وجود مسار صورة مؤقت للرفع كمثال للاستدعاء
                                // final response = await _authService.uploadFile(pickedFilePath, widget.token!);

                                // محاكاة لعملية الاستدعاء البرمجي (API Call Simulation)
                                await Future.delayed(
                                  const Duration(seconds: 2),
                                );

                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Object Detection API called successfully",
                                    ),
                                  ),
                                );
                              } catch (e) {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Error: $e")),
                                );
                              } finally {
                                setState(() => _isScanning = false);
                              }
                            },
                      icon: _isScanning
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.play_arrow_rounded),
                      label: Text(
                        _isScanning ? "Scanning..." : "Start Detection",
                        style: const TextStyle(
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

                  const SizedBox(height: 25),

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
                          Icons.zoom_in_outlined,
                          color: Color(0xFF1976D2),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Pro Tip",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1976D2),
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Hold the camera steady for better detection accuracy. Objects will be identified in real-time.",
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
