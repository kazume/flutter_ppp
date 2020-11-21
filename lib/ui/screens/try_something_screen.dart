import 'dart:ui';

import 'package:flutter/material.dart';

class TrySomethingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, 56),
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1.2, sigmaY: 1.2),
              child: AppBar(
                title: Text('try something'),
                backgroundColor: Colors.blue.withOpacity(0.3),
                elevation: 0.0,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 75.0),
                // Container(
                //   height: 1.0,
                //   // width: double.infinity,
                //   color: Colors.black,
                // ),
                Text('hello world!'),
                Icon(Icons.computer),
                SizedBox(height: 42.0),
                for (int i = 0; i < 40; i++) Text('another text'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
