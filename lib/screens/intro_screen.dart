import 'package:flutter/material.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () =>
                        Navigator.pushReplacementNamed(context, '/sign'),
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Color(0xFF5F5D8B)),
                    ),
                  ),
                ],
              ),
              
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C5CE7).withOpacity(0.2),
borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(120),
                        topRight: Radius.circular(90),
                        bottomLeft: Radius.circular(90),
                        bottomRight: Radius.circular(120),
                      ),
                    ),
                  ),

                  Image.asset('assets/images/air2.png', height: 300),
                ],
              ),
              const SizedBox(),
              const Text(
                'Welcome to\nSneaker Shop',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Find the best sneakers\n and get special discounts.',
                style: TextStyle(fontSize: 16, color: Color(0xFF6B6B80)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(active: true),
                  const SizedBox(width: 8),
                  _buildDot(active: false),
                  const SizedBox(width: 8),
                  _buildDot(active: false),
                ],
              ),
Spacer(),              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/sign'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: 
                    const Color.fromARGB(255, 136, 127, 211),
                   
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool active}) {
    return Container(
      height: 10,
      width: active ? 28 : 10,
      decoration: BoxDecoration(
        color: active ? const Color.fromARGB(255, 90, 81, 163) : const Color(0xFFDAD7F5),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
