import 'package:flutter/material.dart';

class CalculatorTxt extends StatefulWidget {
  const CalculatorTxt({super.key});

  @override
  State<CalculatorTxt> createState() => _CalculatorState();
}

class _CalculatorState extends State<CalculatorTxt> {
  final TextEditingController _num1 = TextEditingController();
  double result = 0;

  void equ() {
    setState(() {
      _num1.text = result.toString();
      result;
    });
  }

  void add() {
    double n1 = double.tryParse(_num1.text) ?? 0;
    result = result + n1;
    _num1.clear();
  }

  void sub() {
    double n1 = double.tryParse(_num1.text) ?? 0;
    result = result - n1;
    _num1.clear();
  }

  void mul() {
    double n1 = double.tryParse(_num1.text) ?? 0;
    result = result * n1;
    _num1.clear();
  }

  void div() {
    double n1 = double.tryParse(_num1.text) ?? 0;
    result = result / n1;
    _num1.clear();
  }

  void clear() {
    result = 0;
    setState(() {
      _num1.clear();
    });
  }

  @override
  void dispose() {
    _num1.dispose();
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    add();
                  },
                  child: Text('+'),
                ),
                FloatingActionButton(
                  onPressed: () {
                    sub();
                  },
                  child: Text('-'),
                ),
                FloatingActionButton(
                  onPressed: () {
                    mul();
                  },
                  child: Text('*'),
                ),
                FloatingActionButton(
                  onPressed: () {
                    div();
                  },
                  child: Text('/'),
                ),
                FloatingActionButton(
                  onPressed: () {
                    clear();
                  },
                  child: Text('Clear'),
                ),
                FloatingActionButton(
                  onPressed: () {
                    equ();
                  },
                  child: Text("="),
                ),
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
