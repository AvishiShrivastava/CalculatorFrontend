import 'package:flutter/material.dart';
import "package:http/http.dart" as http;

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();
  String result = "";

  Future<void> calculate(String operation) async {
    String url =
        "http://10.0.2.2:8080/api/calculator/$operation?a=${num1Controller.text}&b=${num2Controller.text}";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          result = response.body;
        });
      } else {
        setState(() {
          result = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        result = "Failed to connect to backend";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Spring Boot + Flutter Calculator")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              decoration: InputDecoration(labelText: "Enter first number"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: num2Controller,
              decoration: InputDecoration(labelText: "Enter second number"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(onPressed: () => calculate("add"), child: Text("+")),
                ElevatedButton(onPressed: () => calculate("subtract"), child: Text("-")),
                ElevatedButton(onPressed: () => calculate("multiply"), child: Text("×")),
                ElevatedButton(onPressed: () => calculate("divide"), child: Text("÷")),
              ],
            ),
            SizedBox(height: 20),
            Text("Result: $result", style: TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}