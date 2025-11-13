import 'package:flutter/material.dart';
import 'package:start_up/second_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.home, color: Colors.white),
        title: Text("Start Up"),
      ),
      endDrawer: Drawer(),
      body: Center(
        child: Column(
          children: [
            Text("Hello", style: TextStyle(fontSize: 40, color: Colors.amber)),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              label: Text("Click"),
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
