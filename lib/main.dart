import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GalleryScreen(),
    );
  }
}

class GalleryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Gallery Grid"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // First Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildImage("https://picsum.photos/200"),
                buildImage("https://picsum.photos/201"),
              ],
            ),

            // Second Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildImage("https://picsum.photos/202"),
              ],
            ),

          ],
        ),
      ),
    );
  }

  Widget buildImage(String url) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
      ),
      child: Image.network(
        url,
        height: 100,
        width: 100,
        fit: BoxFit.cover,
      ),
    );
  }
}