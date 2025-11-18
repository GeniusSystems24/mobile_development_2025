import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: Wrap(
        spacing: 10,
        direction: Axis.vertical,
        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          FloatingActionButton.small(
            heroTag: "btn1",
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            child: Icon(Icons.store),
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
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
    );
  }
}
