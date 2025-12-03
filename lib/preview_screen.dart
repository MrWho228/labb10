import 'package:flutter/material.dart';

class PreviewScreen extends StatelessWidget {
  final String text;
  final double size;

  const PreviewScreen({
    super.key,
    required this.text,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4E8FF),
      appBar: AppBar(
        title: const Text("Preview"),
        backgroundColor: const Color(0xFFE5C6FF),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(fontSize: size),
          ),
          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C3BBE),
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context, "ok"),
                child: const Text("OK"),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                onPressed: () => Navigator.pop(context, "cancel"),
                child: const Text("Cancel"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
