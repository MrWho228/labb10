import 'package:flutter/material.dart';
import 'preview_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final textController = TextEditingController();
  double fontSize = 20;

  void showMessage(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(msg),
      ),
    );
  }

  Future<void> openPreview() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewScreen(
          text: textController.text,
          size: fontSize,
        ),
      ),
    );

    if (result == "ok") {
      showMessage("Cool!");
    } else if (result == "cancel") {
      showMessage("Let’s try something else");
    } else {
      showMessage("Don't know what to say");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4E8FF),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Text previewer",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            TextField(
              controller: textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter text",
              ),
            ),
            const SizedBox(height: 20),

            Text("Font size: ${fontSize.toInt()}"),
            Slider(
              min: 10,
              max: 100,
              value: fontSize,
              onChanged: (v) => setState(() => fontSize = v),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C3BBE),
                foregroundColor: Colors.white,
              ),
              onPressed: openPreview,
              child: const Text("Preview"),
            )
          ],
        ),
      ),
    );
  }
}
