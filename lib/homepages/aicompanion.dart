import 'package:flutter/material.dart';
import 'package:project/Api/Authservice.dart';

class Aicompanion extends StatefulWidget {
  final String? token;
  const Aicompanion({super.key, this.token});

  @override
  State<Aicompanion> createState() => _AicompanionState();
}

class _AicompanionState extends State<Aicompanion> {
  String selectedMode = "Text";
  final TextEditingController _messageController = TextEditingController();
  bool _isTextEmpty = true;
  final AuthService _authService = AuthService();
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _messageController.addListener(() {
      setState(() {
        _isTextEmpty = _messageController.text.trim().isEmpty;
      });
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: const [
            Text(
              "AI Conversation Companion",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Chat with multilingual, emotion-aware AI",
              style: TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
        centerTitle: true,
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
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        _buildInputModeSelector(),
                        const SizedBox(height: 15),
                        _buildStatusCard(),
                        const SizedBox(height: 25),
                        _buildChatBubble(
                          "Hello! I'm your AI companion. I can help you with voice, text, and sign language communication. How can I assist you today?",
                          "10:30 AM",
                          "friendly",
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                _buildBottomSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _buildQuickAction(
                Icons.thumb_up_alt_outlined,
                "Help me navigate",
              ),
              const SizedBox(width: 10),
              _buildQuickAction(Icons.favorite_border, "Translate sign"),
            ],
          ),
          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: 10),
                const Icon(Icons.add, color: Colors.grey, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F4F8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _messageController,
                      enabled: !_isSending,
                      decoration: const InputDecoration(
                        hintText: "Type your message...",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: (_isTextEmpty || _isSending)
                        ? const Color(0xFFB4C5D6)
                        : const Color(0xFF345A81),
                    child: IconButton(
                      onPressed: (_isTextEmpty || _isSending)
                          ? null
                          : () async {
                              if (widget.token == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please login to chat with AI",
                                    ),
                                  ),
                                );
                                return;
                              }

                              final message = _messageController.text.trim();
                              setState(() => _isSending = true);

                              try {
                                await Future.delayed(
                                  const Duration(seconds: 1),
                                );

                                _messageController.clear();
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Message sent to AI"),
                                  ),
                                );
                              } catch (e) {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Error: $e")),
                                );
                              } finally {
                                setState(() => _isSending = false);
                              }
                            },
                      icon: _isSending
                          ? const SizedBox(
                              height: 15,
                              width: 15,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(
                              Icons.send,
                              color: Colors.white,
                              size: 18,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputModeSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Input Mode",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 15,
                ),
              ),
              Icon(Icons.settings_outlined, size: 20, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildModeTab(Icons.chat_bubble_outline, "Text"),
              const SizedBox(width: 10),
              _buildModeTab(Icons.volume_up_outlined, "Voice"),
              const SizedBox(width: 10),
              _buildModeTab(Icons.front_hand_outlined, "Sign"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModeTab(IconData icon, String label) {
    bool isActive = selectedMode == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMode = label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 50,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF345A81) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: isActive ? null : Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive ? Colors.white : Colors.black87,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.black87,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFFF5F5F5),
          child: Icon(Icons.chat_bubble_outline, color: Colors.grey, size: 18),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "AI Companion Active",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            Text(
              "Emotion detection enabled",
              style: TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ],
        ),
        const Spacer(),
        const Icon(Icons.circle, color: Colors.green, size: 10),
      ],
    ),
  );

  Widget _buildChatBubble(String m, String t, String e) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          e,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(22),
            bottomLeft: Radius.circular(22),
            bottomRight: Radius.circular(22),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              m,
              style: const TextStyle(
                color: Colors.black87,
                height: 1.5,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            Text(t, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
      ),
    ],
  );

  Widget _buildQuickAction(IconData i, String l) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(i, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Text(
          l,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C4A6F),
          ),
        ),
      ],
    ),
  );
}
