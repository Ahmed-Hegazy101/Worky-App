import 'package:flutter/material.dart';

void main() {
  runApp(const WorkYApp());
}

class WorkYApp extends StatelessWidget {
  const WorkYApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF3F5F9),
      ),
      home: const WorkYRoleScreen(),
    );
  }
}

class WorkYRoleScreen extends StatelessWidget {
  const WorkYRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF4A5AF0); // اللون الأزرق الموحد للمشروع

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 40.0),
          child: Column(
            children: [
              // --- LOGO SECTION ---
              const Text(
                'WorkY',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: primaryColor,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 50),

              // --- HEADLINE SECTION (Modified with RichText for "pathway.") ---
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                    height: 1.1,
                  ),
                  children: [
                    TextSpan(text: 'Choose your\n'),
                    TextSpan(
                      text: 'pathway.',
                      style: TextStyle(color: primaryColor), // تغيير لون الكلمة هنا
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Are you here to grow your business or\nto build a career? Select your role to\nbegin.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              // --- SELECTION CARDS ---
              _buildSelectionCard(
                icon: Icons.business_center_outlined,
                title: 'I am a Client',
                subtitle: 'Looking to hire. Access a global\npool of elite talent and scale your\nprojects with precision.',
                actionText: 'START HIRING',
                primaryColor: primaryColor,
              ),
              const SizedBox(height: 20),
              _buildSelectionCard(
                icon: Icons.person_add_alt_1_outlined,
                title: 'I am a Service Provider',
                subtitle: 'Looking for work. Connect with\nhigh-value clients and build your\nprofessional legacy on your terms.',
                actionText: 'FIND PROJECTS',
                primaryColor: primaryColor,
              ),
              const SizedBox(height: 60),

              // --- CONTINUE BUTTON ---
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 25),

              // --- SIGN IN SECTION (Modified with RichText for "Sign In") ---
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(fontSize: 15, color: Color(0xFF6B7280)),
                  children: [
                    TextSpan(text: 'Already have an account? '),
                    TextSpan(
                      text: 'Sign In',
                      style: TextStyle(
                        color: primaryColor, // تغيير لون الكلمة هنا
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String actionText,
    required Color primaryColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: primaryColor, size: 30),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryColor, width: 2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
          ),
          const SizedBox(height: 15),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 15, color: Color(0xFF6B7280), height: 1.6),
          ),
          const SizedBox(height: 35),
          Row(
            children: [
              Text(
                actionText,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: primaryColor),
              ),
              const SizedBox(width: 5),
              Icon(Icons.arrow_forward_rounded, color: primaryColor, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}