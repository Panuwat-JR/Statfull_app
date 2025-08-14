import 'package:flutter/material.dart';
import 'package:satatfull_app/color_changer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0; // แก้ชื่อให้ถูกต้อง

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chapter 7"),
        backgroundColor: const Color.fromARGB(255, 21, 92, 205),
      ),
      body: const Center(
        child: ColorChanger(), // ถ้า ColorChanger ไม่มี const ctor ค่อยเอา const ออก
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _counter++;
          });
          debugPrint('$_counter');
        },
        child: const Icon(Icons.adb_sharp),
      ),
    );
  }
}
