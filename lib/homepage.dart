import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: Column(
        children: [
          SizedBox(height: 250,),
            Center(
              child: Text('Welecome to the Homepage', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 34, color: Colors.white),))
        ],
      ),
    );
  }
}