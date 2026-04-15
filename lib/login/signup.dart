import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String? selectedDisability;
  String? selectedRole;
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // خلفية ثابتة
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Hero(
                    tag: 'logo',
                    child: Center(
                      child: CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage('assets/images/logo.jpeg'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Hero(
                    tag: 'welcome_text',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        "Welcome Back",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const Hero(
                    tag: 'sub_text',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        "Sign in to continue to Be My Sense",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(35),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.7,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Stack(
                              children: [
                                AnimatedAlign(
                                  alignment: Alignment.centerRight,
                                  duration: const Duration(milliseconds: 300),
                                  child: Container(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.35,
                                    height: 38,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => Navigator.pop(context),
                                        child: const Center(
                                          child: Text(
                                            "Sign In",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Expanded(
                                      child: Center(
                                        child: Text(
                                          "Sign Up",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF345A81),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),

                        _label("Full Name"),
                        _buildTextField(Icons.person_outline, "Your name"),

                        _label("Email Address"),
                        _buildTextField(
                          Icons.email_outlined,
                          "your.email@example.com",
                        ),

                        _label("Password"),
                        _buildPasswordField(true, "Enter your password"),

                        _label("Confirm Password"),
                        _buildPasswordField(false, "Confirm your password"),

                        _label("Disability Type"),
                        _buildDropdown(
                          "Select disability type",
                          ["Visual Impairment", "Hearing Impairment", "None"],
                          (val) => setState(() => selectedDisability = val),
                          selectedDisability,
                        ),

                        _label("Role"),
                        _buildDropdown(
                          "Select your role",
                          ["Student", "Educator", "Individual User"],
                          (val) => setState(() => selectedRole = val),
                          selectedRole,
                        ),

                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF345A81),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              "Create Account",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                        _buildDividerText("Or continue with"),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _buildSocialBtn(
                                Icons.g_mobiledata,
                                "Google",
                                () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildSocialBtn(
                                Icons.apple,
                                "Apple",
                                () {},
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                        _buildDividerText("Accessibility Options"),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _buildSpecialBtn(
                                Icons.mic,
                                "Voice Login",
                                const Color(0xFFE3F2FD),
                                const Color(0xFF1976D2),
                                () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildSpecialBtn(
                                Icons.visibility,
                                "Sign Login",
                                const Color(0xFFF3E5F5),
                                const Color(0xFF8E24AA),
                                () {},
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildGuestBtn(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Hero(
                    tag: 'footer_text',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        "Voice commands enabled . High contrast mode available",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF64B5F6),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(top: 15, bottom: 8),
    child: Text(
      t,
      style: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: Colors.black87,
      ),
    ),
  );

  Widget _buildTextField(IconData i, String h) {
    return TextField(
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(i, size: 20, color: Colors.grey.shade600),
        hintText: h,
        hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 13),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade100),
        ),
      ),
    );
  }

  Widget _buildPasswordField(bool first, String hint) {
    bool v = first ? _isPasswordVisible : _isConfirmVisible;
    return TextField(
      obscureText: !v,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.lock_outline,
          size: 20,
          color: Colors.grey.shade600,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            v ? Icons.visibility : Icons.visibility_off,
            size: 20,
            color: Colors.grey.shade600,
          ),
          onPressed: () => setState(() {
            if (first)
              _isPasswordVisible = !_isPasswordVisible;
            else
              _isConfirmVisible = !_isConfirmVisible;
          }),
        ),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 13),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade100),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String h,
    List<String> items,
    Function(String?) onCh,
    String? curr,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: curr,
          hint: Text(
            h,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          ),
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey.shade600,
          ),
          borderRadius: BorderRadius.circular(12),
          items: items
              .map(
                (val) => DropdownMenuItem(
                  value: val,
                  child: Text(
                    val,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ),
              )
              .toList(),
          onChanged: onCh,
        ),
      ),
    );
  }

  Widget _buildDividerText(String t) => Row(
    children: [
      const Expanded(child: Divider(thickness: 1)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          t,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ),
      const Expanded(child: Divider(thickness: 1)),
    ],
  );

  Widget _buildSocialBtn(IconData i, String l, VoidCallback onTap) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(i, size: 24),
            const SizedBox(width: 8),
            Text(
              l,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildSpecialBtn(
    IconData i,
    String l,
    Color bg,
    Color tc,
    VoidCallback onTap,
  ) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(i, size: 20, color: tc),
            const SizedBox(width: 8),
            Text(
              l,
              style: TextStyle(
                color: tc,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildGuestBtn() => SizedBox(
    width: double.infinity,
    height: 50,
    child: OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        "Continue as Guest",
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    ),
  );
}
