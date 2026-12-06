import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset("assets/onbording.png").image,
          ),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
           
            
            
            
          ],
        ),
      ),
    );
  }
}
