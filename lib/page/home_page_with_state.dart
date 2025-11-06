import 'package:flutter/material.dart';

class HomePageWithState extends StatefulWidget {
  HomePageWithState({super.key});
  int _counter2 = 0;

  @override
  State<HomePageWithState> createState() => _HomePageWithStateState();
}

class _HomePageWithStateState extends State<HomePageWithState> {
  int _counter = 0;

  void add() {
    setState(() {
      _counter++;
    });
  }

  void sub() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(_counter.toString(), style: TextStyle(fontSize: 30)),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: () {
              add();
            },
            child: Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () {
              sub();
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
