import 'package:flutter/material.dart';
import 'inicial_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5DFD7),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final double height = constraints.maxHeight;

            return Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/telai.png',
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  left: width * 0.20,
                  right: width * 0.20,
                  top: height * 0.67,
                  height: height * 0.10,
                  child: Material(
                    color: Colors.transparent, // tira esta cor depois de alinhar
                    borderRadius: BorderRadius.circular(32),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const InitialScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}