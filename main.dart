import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OngVongChong',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text('OngVongChong'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(50),
        child: Column(
          children: [
            const SizedBox(height: 80),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBox(Colors.red, "1", 80, 80),
                _buildBox(Colors.green, "2", 80, 80),
                _buildBox(Colors.blue, "3", 80, 80),
              ],
            ),

            const SizedBox(height: 100),
            Container(
              height: 120,
              width: double.infinity,
              color: Colors.orange,
              child: const Center(child: Text("Large Box")),
            ),

            const SizedBox(height: 100),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBox(Colors.purple, "left", 60, 90),
                _buildBox(Colors.teal, "right", 60, 90),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBox(Color color, String text, double h, double w) {
    return Container(
      height: h,
      width: w,
      color: color,
      child: Center(child: Text(text)),
    );
  }
}
