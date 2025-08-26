import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('My First App'),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 107, 151, 95),
          foregroundColor: Colors.black,
        ),
         floatingActionButton: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    count--;
                  });
                },
                backgroundColor: const Color.fromARGB(255, 107, 151, 95),
                foregroundColor: Colors.black,
                child: const Icon(Icons.remove),
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    count++;
                  });
                },
                backgroundColor: const Color.fromARGB(255, 107, 151, 95),
                foregroundColor: Colors.black,
                child: const Icon(Icons.add),
              ),
            ],
          ) ,
         ),
        body: Container(
          color: const Color.fromARGB(255, 152, 230, 173),
          child: Center(
            child: Text(
              'Count: $count',
              style: TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
