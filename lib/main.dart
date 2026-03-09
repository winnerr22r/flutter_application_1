import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Colors.blueAccent,
        ),
      ),
      home: const MLBBPage(),
    );
  }
}

class MLBBPage extends StatelessWidget {
  const MLBBPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Widget AppBar
      appBar: AppBar(
        title: const Text("Mobile Legends Bang Bang"),
        backgroundColor: Colors.blueGrey[900],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 2. Widget Image
            Image.network(
              'https://akmweb.youngjoygame.com/web/gms/image/035dc43d58d576c382951f41913e49c6.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.contain,
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 220,
                  color: Colors.grey[800],
                  child: const Icon(Icons.error, color: Colors.red, size: 50),
                );
              },
            ),

            const SizedBox(height: 20),

            // 3. Widget Text
            const Text(
              "Welcome to Land of Dawn",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),

            // 4. Widget Container
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[800],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.amber, width: 2),
                ),
                child: const Text(
                  "Kalahkan musuhmu dan jadilah Mythic Glory! Gunakan strategi tim terbaik untuk menghancurkan Nexus lawan.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            // 5. Widget Row & Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.military_tech, color: Colors.amber, size: 30),
                SizedBox(width: 10),
                Text(
                  "Rank: Mythical Glory",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
