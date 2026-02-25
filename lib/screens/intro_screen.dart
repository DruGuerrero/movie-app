import 'package:flutter/material.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome Screen')),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/silenthill.jpg', fit: BoxFit.cover,)),
          Align(
            alignment: const Alignment(0, -0.5),
            child: const Text(
              'Welcome',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Colors.black,
                    offset: Offset(5, 5),
                  ),
                ],
              )
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.5),
            child: 
              ElevatedButton(
                onPressed: () {},
                child: const Text('Start')
              )
          )
        ],
      ),
    );
  }
}
