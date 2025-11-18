import 'package:flutter/material.dart';
import 'package:start_up/second_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var color = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.home, color: color),
        title: Text("Start Up"),
      ),
      endDrawer: Drawer(),
      body: Center(
        child: Column(
          children: [
            Text("Hello", style: TextStyle(fontSize: 40, color: Colors.amber)),
            FilledButton.icon(
              onPressed: () {
                if (color == Colors.red)
                  color = Colors.white;
                else
                  color = Colors.red;
                setState(() {});
              },
              label: Text("Click"),
              icon: Icon(Icons.add),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              label: Text("Check"),
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
      // زر عائم
      floatingActionButton: Wrap(
        spacing: 10,
        direction: Axis.vertical,
        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          FloatingActionButton.extended(
            heroTag: "btn1",
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            label: Text("Store"),
            icon: Icon(Icons.store),
            onPressed: () {
              print("FloatingActionButton is clicked");
            },
          ),
          // زر عائم عادي
          FloatingActionButton(
            
            child: Icon(Icons.store),
            onPressed: () {
              print("FloatingActionButton is clicked");
            },
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
