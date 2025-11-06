import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final TextEditingController _num1 = TextEditingController();
  final TextEditingController _num2 = TextEditingController();
  double result = 0;

  void add() {
    double n1 = double.tryParse(_num1.text) ?? 0;
    double n2 = double.tryParse(_num2.text) ?? 0;
    result = n1 + n2;
    setState(() {
      result;
    });
  }

  @override
  void dispose() {
    _num1.dispose();
    _num2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calcuator'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: _num1,
              decoration: InputDecoration(
                hintText: "Enter First Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: EdgeInsets.all(20),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _num2,
              decoration: InputDecoration(
                hintText: "Enter Second Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                contentPadding: EdgeInsets.all(20),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    add();
                  },
                  child: Text('+'),
                ),
                FloatingActionButton(onPressed: () {}, child: Text('-')),
                FloatingActionButton(onPressed: () {}, child: Text('*')),
                FloatingActionButton(onPressed: () {}, child: Text('/')),
              ],
            ),
            SizedBox(height: 20),
            Text("Result : $result", style: TextStyle(fontSize: 40)),
          ],
        ),
      ),
    );
  }
}
