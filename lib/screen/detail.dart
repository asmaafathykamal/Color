import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Color color;

  DetailScreen({required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      appBar: AppBar(backgroundColor: color, elevation: 0),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Back"),
        ),
      ),
    );
  }
}
